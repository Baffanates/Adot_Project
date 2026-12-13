const axios = require('axios');
const express = require('express');
const bodyParser = require('body-parser');
const port = 8443; 
const TelegramBot = require('node-telegram-bot-api');
const { fetchCategoriesbyRank, fetchTopics, fetchInsights, chat, fetchInsightId, fetchSavedInsights, getStickerSetInfo, signup, login, createJournal,getImageInfo, getJournal,getVoiceInfo, fetchJournal, saveInsight } = require('./services/telegramService');
require('dotenv').config();
const player = require('play-sound')();
const bot = new TelegramBot(process.env.BOT_TOKEN);
const registrationData = {};
const inMemorySessions = {};
const ConversationState = {
  NONE: 'none',
  SIGNUP_PHONE: 'signup_phone',
  SIGNUP_FIRST_NAME: 'signup_first_name',
  SIGNUP_LAST_NAME: 'signup_last_name',
  LOGIN_PHONE: 'login_phone',
  LOGIN_PASSWORD: 'login_password',
  INSIGHT: 'insight',
  ADDING_JOURNAL: 'adding_journal',
  ADDING_JOURNAL_CONTENT: 'adding_journal_content',
  ADD_VOICE: 'add_voice',
  ADD_IMAGE: 'add_image',
  ADDING_JOURNAL_VOICE_IMAGE: '',
  START_CHAT: 'start_chat',
};

const userStates = {};
const userLanguage = {};
const bookEmojis = ['📚', '📖', '📕', '📗', '📘', '📙', '📔', '📚', '📖', '📕'];
const stickerSetName = 'PlushBabyBunny';
const userJournalData = {};
let conversationActive = true;
const app = express();

const webhookUrl = 'https://adot-cxp6.onrender.com/webhook';  


bot.setWebHook(webhookUrl);

bot.on('webhook_error', (error) => {
  console.error('Webhook error:', error);
});

app.use(bodyParser.json());

app.post('/webhook', (req, res) => {
  bot.processUpdate(req.body);
  res.sendStatus(200);
});

app.listen(port, () => {
  console.log(`Bot server is listening at port ${port}`);
});


bot.on('contact', async (msg) => {
  const chatId = msg.chat.id;
  const userId = msg.from.id;
  const phoneNumber = msg.contact.phone_number;

  const state = userStates[chatId];

  if (state === ConversationState.SIGNUP_PHONE) {
    registrationData[userId] = { phoneNumber };
    bot.sendMessage(chatId, 'What\'s your name mommy?');
    userStates[chatId] = ConversationState.SIGNUP_FIRST_NAME;
  } else if (state === ConversationState.LOGIN_PHONE) {
    registrationData[chatId] = { phoneNumber };
    userStates[chatId] = ConversationState.LOGIN_PASSWORD;
  }
  
});

function startJournalProcess(chatId) {
  bot.sendMessage(chatId, 'What should we name today?');
  userStates[chatId] = ConversationState.ADDING_JOURNAL;
}


function chunkText(text, chunkSize) {
  const chunks = [];
  for (let i = 0; i < text.length; i += chunkSize) {
    chunks.push(text.slice(i, i + chunkSize));
  }
  return chunks;
}

function sendOptions(chatId) {
  const optionsKeyboard = {
    reply_markup: {
      inline_keyboard: [
        [
          {
            text: '📖 Read Insights',
            callback_data: 'read_blogs_clicked',
          },
         

        ],
      ],
    },
  };
  
  bot.sendMessage(chatId, 'You have successfully signed up! What would you like to do now?', optionsKeyboard);
}

function sendOptionsChat(chatId) {
  conversationActive = false;
 const optionsKeyboard = {
   reply_markup: {
     inline_keyboard: [
       [
         {
           text: '📖 Read Insights',
           callback_data: 'read_blogs_clicked',
         },
         { text: '📝 Read Journal', callback_data: 'read_journals' },

       ],
     ],
   },
 };
 
 bot.sendMessage(chatId,"Thank you for talking to me!", optionsKeyboard);
}

function startChatProcess(chatId) {
  bot.sendMessage(chatId, 'Hello Lovely! This is your virtual Adot, your pregnancy companion!');
  userStates[chatId] = ConversationState.START_CHAT;
}

async function sendFirstInsight(chatId, insight, language) {
  
  const contentChunks = chunkText(language==="am" && insight.versions[1]?.content ? insight.versions[1]?.content : insight.versions[0]?.content, 1000);
  const insightMessage = `<b>${language==="am" && insight.versions[1]?.title ? insight.versions[1]?.title : insight.versions[0]?.title}</b><a href="${insight.thumbnailImage}">&#8205;</a>\n\n${contentChunks[0]}`;

  const keyboard = {
    inline_keyboard: [
      [
        { text: 'Next', callback_data: 'next_chunk' },
        { text: '🔙 Back to Main Menu', callback_data: 'back_to_main_menu' },
      ],
      [
        { text: 'Save', callback_data:  `save_insight_${insight._id}` },
      ],
    ],
  };

   const message = await bot.sendMessage(chatId, insightMessage, {
                      reply_markup: keyboard,
                      parse_mode: 'HTML',
                    });

  inMemorySessions[chatId] = {
    state: ConversationState.INSIGHT,
    insightId: insight._id,
    insightMessageId: message.message_id,
    contentChunks: contentChunks,
    currentChunkIndex: 0,
    insight: insight,  
  };
}
async function sendFirstSavedInsight(chatId, insight, language) {
  const contentChunks = chunkText(language==="am" && insight.versions[1]?.content ? insight.versions[1]?.content : insight.versions[0]?.content, 1000);
  const insightMessage = `<b>${language==="am" && insight.versions[1]?.title ? insight.versions[1]?.title : insight.versions[0]?.title}</b><a href="${insight.thumbnailImage}">&#8205;</a>\n\n${contentChunks[0]}`;

  const keyboard = {
    inline_keyboard: [
      [
        { text: 'Next', callback_data: 'savednext_chunk' },
        { text: '🔙 Back to Main Menu', callback_data: 'back_to_main_menu' },
      ],
      [
        { text: 'Unsave Insight', callback_data:  `save_insight_${insight._id}` },
      ],
    ],
  };

   const message = await bot.sendMessage(chatId, insightMessage, {
                      reply_markup: keyboard,
                      parse_mode: 'HTML',
                    });

  inMemorySessions[chatId] = {
    state: ConversationState.INSIGHT,
    insightId: insight._id,
    insightMessageId: message.message_id,
    contentChunks: contentChunks,
    currentChunkIndex: 0,
    insight: insight,  
  };
}


async function updateInsight(chatId, action) {
  const session = inMemorySessions[chatId];
  
  if (session && session.state === ConversationState.INSIGHT) {
    if (action === 'next_chunk') {
      
              const nextChunkIndex = session.currentChunkIndex + 1;
              if (nextChunkIndex < session.contentChunks.length) {
                const contentChunk = session.contentChunks[nextChunkIndex];
                
                await bot.editMessageText(contentChunk, {
                  chat_id: chatId,
                  message_id: session.insightMessageId,
                  reply_markup: {
                    inline_keyboard: [
                      [{ text: 'Previous', callback_data: 'prev_chunk' }],
                      nextChunkIndex < session.contentChunks.length - 1
                        ? [{ text: 'Next', callback_data: 'next_chunk' }]
                        : [{ text: '🔙 Back to Main Menu', callback_data: 'back_to_main_menu' }, 
                          { text: 'Save', callback_data: `save_insight_${session.insight._id}` },
                        ],
                    ],
                  },
                });
        
                session.currentChunkIndex = nextChunkIndex;
              }
            
    } else if (action === 'prev_chunk') {
      const prevChunkIndex = session.currentChunkIndex - 1;
      if (prevChunkIndex >= 0) {
        if (prevChunkIndex === 0) {
          const insightMessage = `<b>${session.insight.title}</b><a href="${session.insight.thumbnailImage}">&#8205;</a>\n\n${session.contentChunks[0]}`;

          await bot.editMessageText(insightMessage, {
            chat_id: chatId,
            message_id: session.insightMessageId,
            reply_markup: {
              inline_keyboard: [
                [{ text: 'Next', callback_data: 'next_chunk' }],
                [{ text: '🔙 Back to Main Menu', callback_data: 'back_to_main_menu' }, { text: 'Save', callback_data: `save_insight_${session.insight._id}` }, ],
              ],
            },
            parse_mode: 'HTML',
          });
        } else {
          const contentChunk = session.contentChunks[prevChunkIndex];
          await bot.editMessageText(contentChunk, {
            chat_id: chatId,
            message_id: session.insightMessageId,
            reply_markup: {
              inline_keyboard: [
                prevChunkIndex > 0
                  ? [{ text: 'Previous', callback_data: 'prev_chunk' }]
                  : [],
                [{ text: 'Next', callback_data: 'next_chunk' }],
                [{ text: '🔙 Back to Main Menu', callback_data: 'back_to_main_menu' },  { text: 'Save', callback_data: 'save_insight' },],
              ],
            },
          });
        }

        session.currentChunkIndex = prevChunkIndex;
      }
    } else if (action === 'back_to_main_menu') {
     
    }
  }
}

async function updateSavedInsight(chatId, action) {
  const session = inMemorySessions[chatId];

  if (session && session.state === ConversationState.INSIGHT) {
    if (action === 'next_chunk') {
      
              const nextChunkIndex = session.currentChunkIndex + 1;
              if (nextChunkIndex < session.contentChunks.length) {
                const contentChunk = session.contentChunks[nextChunkIndex];
        
                await bot.editMessageText(contentChunk, {
                  chat_id: chatId,
                  message_id: session.insightMessageId,
                  reply_markup: {
                    inline_keyboard: [
                      [{ text: 'Previous', callback_data: 'savedprev_chunk' }],
                      nextChunkIndex < session.contentChunks.length - 1
                        ? [{ text: 'Next', callback_data: 'savednext_chunk' }]
                        : [{ text: '🔙 Back to Main Menu', callback_data: 'back_to_main_menu' }, 
                          { text: 'UnSave', callback_data: `save_insight_${session.insight._id}` },
                        ],
                    ],
                  },
                });
        
                session.currentChunkIndex = nextChunkIndex;
              }
            
    } else if (action === 'prev_chunk') {
      const prevChunkIndex = session.currentChunkIndex - 1;
      if (prevChunkIndex >= 0) {
        if (prevChunkIndex === 0) {
          // const insightMessage = `[${session.insight.title}](${session.insight.thumbnailImage})`;
          const insightMessage = `<b>${session.insight.title}</b><a href="${session.insight.thumbnailImage}">&#8205;</a>\n\n${session.contentChunks[0]}`;

          await bot.editMessageText(insightMessage, {
            chat_id: chatId,
            message_id: session.insightMessageId,
            reply_markup: {
              inline_keyboard: [
                [{ text: 'Next', callback_data: 'savednext_chunk' }],
                [{ text: '🔙 Back to Main Menu', callback_data: 'back_to_main_menu' }, { text: 'Save', callback_data: `save_insight_${session.insight._id}` }, ],
              ],
            },
            parse_mode: 'HTML',
          });
        } else {
          const contentChunk = session.contentChunks[prevChunkIndex];
          await bot.editMessageText(contentChunk, {
            chat_id: chatId,
            message_id: session.insightMessageId,
            reply_markup: {
              inline_keyboard: [
                prevChunkIndex > 0
                  ? [{ text: 'Previous', callback_data: 'prev_chunk' }]
                  : [],
                [{ text: 'Next', callback_data: 'next_chunk' }],
                [{ text: '🔙 Back to Main Menu', callback_data: 'back_to_main_menu' },  { text: 'Save', callback_data: 'save_insight' },],
              ],
            },
          });
        }

        session.currentChunkIndex = prevChunkIndex;
      }
    } else if (action === 'back_to_main_menu') {
    
    }
  }
}

function requestPhoneNumber(chatId, state) {
  const request = {
    chat_id: chatId,
    text: 'Please share your phone number with us:',
    reply_markup: {
      keyboard: [
        [
          {
            text: 'Share My Phone Number',
            request_contact: true,
          },
        ],
      ],
      one_time_keyboard: true,
    },
  };

  userStates[chatId] = state;
 
  bot.sendMessage(chatId, request.text, {
    reply_markup: JSON.stringify(request.reply_markup),
  });
}

function generatePassword() {

  let password = 'Password78&';

  return password;
}

bot.on('callback_query', async (query) => {2
  const chatId = query.message.chat.id;
  const data = query.data;
  
  if (!userLanguage[chatId]) {
    userLanguage[chatId] = { language: 'en' };  
  }

  if (data.startsWith('switch_language_')) {
    const newLanguage = data.replace('switch_language_', '');
    userLanguage[chatId].language = newLanguage;
    bot.answerCallbackQuery(query.id, {
      text: `Language switched to ${newLanguage === 'en' ? 'English' : 'Amharic'}`,
      show_alert: true,
    });
  } 

  if (data === 'read_blogs_clicked') {
    
    const stickerFileId = 'CAACAgIAAxUAAWU7PifuAAG6IYAojciURawVU-DCbgACRDAAAnKWOEsFrs68HEJi_DAE';
    const stickerMessage = await bot.sendSticker(chatId, stickerFileId);
    const userId = query.from.id;
    const categories = await fetchCategoriesbyRank();
    const randomBookEmoji = bookEmojis[Math.floor(Math.random() * bookEmojis.length)];
    
    const categoryButtons = categories.map((category) => {
      const { title, versions, desc, _id, topics } = category;
      const buttonCaption = `${randomBookEmoji} ${ userLanguage[chatId].language==="am" && versions[1]?.title ? versions[1]?.title : versions[0]?.title}`;

      return [{
        text: buttonCaption,
        callback_data: `category_${_id}`, 
      }];
    });

    
    const backButton = [{
      text: '🔙 Back to Main Menu',
      callback_data: 'back_to_main_menu',
    }];
  
    categoryButtons.push(backButton);

    const categoryKeyboard = {
      reply_markup: {
        inline_keyboard: categoryButtons,
      },
    };
    bot.deleteMessage(chatId, stickerMessage.message_id);
    const chooseCategoryText = userLanguage[chatId].language === 'am' ? 'ምድብ ይምረጡ፡-፡-' : 'Choose a category:';
    bot.sendMessage(chatId, chooseCategoryText, categoryKeyboard);
    
  } 

  else if (data.startsWith('category_')) {
    const categoryId = data.replace('category_', '');
    const stickerFileId = 'CAACAgIAAxUAAWU7PifuAAG6IYAojciURawVU-DCbgACRDAAAnKWOEsFrs68HEJi_DAE';
    const stickerMessage = await bot.sendSticker(chatId, stickerFileId);
    const topics = await fetchTopics(categoryId);
    
    const topicButtons = topics.map((topic) => {
      const { versions, description, _id } = topic;
      const buttonCaption = `${ userLanguage[chatId].language==="am" && versions[1]?.title ? versions[1]?.title : versions[0]?.title}`;

      return [{
        text: buttonCaption,
        callback_data: `topic_${_id}`, 
      }];
    });

    
    const backButton = [{
      text: '🔙 Back to Main Menu',
      callback_data: 'back_to_main_menu',
    }];

 
    topicButtons.push(backButton);

    const topicKeyboard = {
      reply_markup: {
        inline_keyboard: topicButtons,
      },
    };
    bot.deleteMessage(chatId, stickerMessage.message_id);
    const chooseTopicText = userLanguage[chatId].language === 'am' ? 'ርዕስ ይምረጡ፡-' : 'Choose a topic:';
    bot.sendMessage(chatId, chooseTopicText, topicKeyboard);

  }

  else if (data.startsWith('topic_')) {
    const topicId = data.replace('topic_', '');
    const stickerFileId = 'CAACAgIAAxUAAWU7PifuAAG6IYAojciURawVU-DCbgACRDAAAnKWOEsFrs68HEJi_DAE';
    const stickerMessage = await bot.sendSticker(chatId, stickerFileId);
   
   
    const insights = await fetchInsights(topicId);

    const numberedInsights = insights.map((insight, index) => {
      const { versions, title, content } = insight;
      const insightMessage = `${index + 1}. ${userLanguage[chatId].language==="am" && versions[1]?.title ? versions[1]?.title : versions[0]?.title}}`;
    
      return insightMessage;
    });
    
    const textMessage = numberedInsights.join('\n\n');
    bot.sendMessage(chatId, textMessage);
   
    const buttons = numberedInsights.map((_insightMessage, index) => {
      return {
        text: `${index + 1}`,
        callback_data: `insight_${insights[index]._id}`, 
      };
    });


    const buttonsInRows = [];
    const buttonsPerRow = 5;
    for (let i = 0; i < buttons.length; i += buttonsPerRow) {
      buttonsInRows.push(buttons.slice(i, i + buttonsPerRow));
    }

    const insightSelectionKeyboard = {
      reply_markup: {
        inline_keyboard: buttonsInRows,
      },
    };

    const backButton = [{
      text: '🔙 Back to Main Menu',
      callback_data: 'back_to_main_menu',
    }];
    buttonsInRows.push(backButton)
    bot.deleteMessage(chatId, stickerMessage.message_id);
    setTimeout(() => {
      const chooseInsightText = userLanguage[chatId].language === 'am' ? 'ጽሑፉን በቁጥር ይምረጡ፡፡-' : 'Choose an Insight by number:';
      bot.sendMessage(chatId, chooseInsightText, insightSelectionKeyboard);
    }, 500);
   
      
  }

  else if (data.startsWith('insight_')) {
    const insightId = data.replace('insight_', '');
    const stickerFileId = 'CAACAgIAAxUAAWU7PifuAAG6IYAojciURawVU-DCbgACRDAAAnKWOEsFrs68HEJi_DAE';
    const stickerMessage = await bot.sendSticker(chatId, stickerFileId);
    const insight = await fetchInsightId(insightId);
    if (insight) {
      bot.deleteMessage(chatId, stickerMessage.message_id);
      sendFirstInsight(chatId, insight, userLanguage[chatId].language);
    }
  } 
  else if (data.startsWith('saved_insights')) {
    const userId = query.from.id;
    const stickerFileId = 'CAACAgIAAxUAAWU7PifuAAG6IYAojciURawVU-DCbgACRDAAAnKWOEsFrs68HEJi_DAE';
    const stickerMessage = await bot.sendSticker(chatId, stickerFileId);
   
    const insights = await fetchSavedInsights(userId);

    const numberedInsights = insights.map((insight, index) => {
      const { versions, title, content } = insight;
      const insightMessage = `${index + 1}. ${userLanguage[chatId]==="am" && versions[1]?.title ? versions[1]?.title : versions[0]?.title}`;
      return insightMessage;
    });
    
    const textMessage = numberedInsights.join('\n\n');
    bot.sendMessage(chatId, textMessage);
   
    const buttons = numberedInsights.map((_insightMessage, index) => {
      return {
        text: `${index + 1}`,
        callback_data: `savedinsight_${insights[index]._id}`, 
      };
    });


    const buttonsInRows = [];
    const buttonsPerRow = 5;
    for (let i = 0; i < buttons.length; i += buttonsPerRow) {
      buttonsInRows.push(buttons.slice(i, i + buttonsPerRow));
    }

    const insightSelectionKeyboard = {
      reply_markup: {
        inline_keyboard: buttonsInRows,
      },
    };

    const backButton = [{
      text: '🔙 Back to Main Menu',
      callback_data: 'back_to_main_menu',
    }];
    buttonsInRows.push(backButton)

    bot.deleteMessage(chatId, stickerMessage.message_id);
    setTimeout(() => {
      const chooseInsightText = userLanguage[chatId].language === 'am' ? 'ጽሑፉን በቁጥር ይምረጡ፡፡-' : 'Choose an Insight by number:';
      bot.sendMessage(chatId, chooseInsightText, insightSelectionKeyboard);
    }, 500);
   
      
  }

  else if (data.startsWith('save_insight_')) {
    const userId = query.from.id;
    const insightId = data.replace('save_insight_', '');
    const stickerFileId = 'CAACAgIAAxUAAWVEtg-r-p81nJ4m3DWGOoCO33dCAAIHAQACK15TCxVRnorAEhLAMwQ';
    
    const stickerMessage = await bot.sendSticker(chatId, stickerFileId);

    const savedPayload = {
      savedInsightId: `${insightId}`,
    };
    const response = await saveInsight(savedPayload, userId )
    bot.deleteMessage(chatId, stickerMessage.message_id);
    if (response.status === 200){
      const stickerFileId = 'CAACAgEAAxUAAWVMwKfPmf8aFr5gshWWdXguwaLnAAICAgAC8bfoR--VJoJ-OwWQMwQ';
      const stickerMessage = await bot.sendSticker(chatId, stickerFileId);

      setTimeout(() => {
        bot.deleteMessage(chatId, stickerMessage.message_id);
      },1000);
  }
    else{
     
      bot.sendMessage(chatId, "Error saving insight!")
    }
  }
  else if (data.startsWith('savedinsight_')) {
    const insightId = data.replace('savedinsight_', '');
    const stickerFileId = 'CAACAgIAAxUAAWU7PifuAAG6IYAojciURawVU-DCbgACRDAAAnKWOEsFrs68HEJi_DAE';
    const stickerMessage = await bot.sendSticker(chatId, stickerFileId);
    const insight = await fetchInsightId(insightId);
    if (insight) {
      bot.deleteMessage(chatId, stickerMessage.message_id);

      sendFirstSavedInsight(chatId, insight, userLanguage[chatId].language);
    }
  } 
  else if (data === 'savednext_chunk' || data === 'savedprev_chunk' || data === 'back_to_menu') {
    updateSavedInsight(chatId, data);
  }
  
  else if (data === 'next_chunk' || data === 'prev_chunk' || data === 'back_to_menu') {
    updateInsight(chatId, data);
  }
  
  else if (data === 'log_in_clicked') {
    requestPhoneNumber(chatId, ConversationState.LOGIN_PHONE);

  } 
  
  else if (data === 'sign_up_clicked') {
    requestPhoneNumber(chatId, ConversationState.SIGNUP_PHONE);
  }

  else if (data === 'add_info_clicked') {
    
    const insight = await getStickerSetInfo();
    console.log(insight.data.stickers)
  }

  else if (data === 'back_to_main_menu') {
    
    const optionsKeyboard = {
      reply_markup: {
        inline_keyboard: [
          [
            { text: '🇬🇧 English', callback_data: 'switch_language_en' },
            { text: '🇪🇹 አማርኛ', callback_data: 'switch_language_am' },
          ],
          [
            { text: '📖 Journal', callback_data: 'journal' },
            { text: '📝 Saved Insights', callback_data: 'saved_insights' },
          ],
          [
            { text: '📸 Read Insights ', callback_data: 'read_blogs_clicked' },
            { text: '🔙 Back to Main', callback_data: 'back_to_main_menu' },
          ],
        ],
      },
    };

    bot.sendMessage(chatId, '🔙 Back to Main Menu:', optionsKeyboard);
  }
  else if (data === 'back_to_main_chat') {
    
    sendOptionsChat(chatId)
  }

  else if (data === 'record_voice') {
    bot.sendMessage(chatId, 'Please start recording your voice.');
    userStates[chatId] = ConversationState.ADD_VOICE;
  } 
  
  else if (data === 'add_image') {
    bot.sendMessage(chatId, 'Please send an image for your journal.');
    userStates[chatId] = ConversationState.ADD_IMAGE;
  } 
  else if (data === 'start_journal') {
    startJournalProcess(chatId);
  } 
  else if (data.startsWith('read_journal_')) {
    const userId = query.from.id;
    const journalId = data.replace('read_journal_', '');
    const stickerFileId = 'CAACAgIAAxUAAWU7PifuAAG6IYAojciURawVU-DCbgACRDAAAnKWOEsFrs68HEJi_DAE';
    const stickerMessage = await bot.sendSticker(chatId, stickerFileId);
   
    const journal = await fetchJournal(journalId, userId);

    const journalMessage = `<b>${journal.title}</b>\n\n${journal.content}`;
    
    bot.sendMessage(chatId, journalMessage, {
      parse_mode: 'HTML',
    });
    const response = await getVoiceInfo(journal.voiceUrl)
  
    const responseImage = await getImageInfo(journal.imageUrl)

    

    const imageFileId = responseImage.data.result.file_id

    bot.getFile(imageFileId).then((response) => {
      if (response && response.file_path) {
        const fileUrl = `https://api.telegram.org/file/bot${process.env.BOT_TOKEN}/${response.file_path}`;
  
        axios
          .get(fileUrl, { responseType: 'stream' })
          .then((imageResponse) => {
            if (imageResponse.status === 200) {
              bot.sendPhoto(chatId, imageResponse.data);
            } else {
              
              bot.sendMessage(chatId, 'Failed to retrieve the image file.');
            }
          })
          .catch((error) => {
            
            bot.sendMessage(chatId, 'Failed to retrieve the image file.');
          });
      } else {
        bot.sendMessage(chatId, 'Failed to retrieve the image file details.');
      }
    });
      
    const voiceFileId = response.data.result.file_id
    bot.getFile(voiceFileId).then((response) => {
      if (response && response.file_path) {
        const fileUrl = `https://api.telegram.org/file/bot${process.env.BOT_TOKEN}/${response.file_path}`;
  
        axios
          .get(fileUrl, { responseType: 'stream' })
          .then((voiceResponse) => {
            if (voiceResponse.status === 200) {
              bot.sendVoice(chatId, voiceResponse.data);
            } else {
              bot.sendMessage(chatId, 'Failed to retrieve the voice file.');
            }
          })
          .catch((error) => {
            console.error(error);
            bot.sendMessage(chatId, 'Failed to retrieve the voice file.');
          });
      } else {
        bot.sendMessage(chatId, 'Failed to retrieve the voice file details.');
      }
    });
 

    bot.deleteMessage(chatId, stickerMessage.message_id);
 const featuresKeyboard = {
  reply_markup: {
    inline_keyboard: [
      [
        {
          text: '📸 Read Insights',
          callback_data: 'read_blogs_clicked',
        },
        { text: '📝 Read Journal', callback_data: 'read_journals' },
      ],
      [
        { text: '🔙 Back to Main', callback_data: 'back_to_main_menu' },
      ],
    ],
  },
};
const welcomeMessage = `
   Do you want to read more? 😊`;

  
  setTimeout(() => {
    bot.sendMessage(chatId, welcomeMessage, featuresKeyboard);
  },1000);
  }
  else if (data === 'read_journals') {
    const userId = query.from.id;
    const stickerFileId = 'CAACAgIAAxUAAWU7PifuAAG6IYAojciURawVU-DCbgACRDAAAnKWOEsFrs68HEJi_DAE';
    const stickerMessage = await bot.sendSticker(chatId, stickerFileId);
  

    const journals = await getJournal(userId);

    console.log(journals)
    
    if (journals.statusCode === '500'){

      const optionsKeyboard = {
        reply_markup: {
          inline_keyboard: [
            [
              {
                text: 'Sign Up',
                callback_data: 'sign_up_clicked',
              },
            
              {
                text: '💬 Chat',
                callback_data: 'start_chat',
              }
              
            ],
          ],
        },
      };

      bot.sendMessage(chatId,  journals.message, optionsKeyboard);
    }
    
      const randomBookEmoji = bookEmojis[Math.floor(Math.random() * bookEmojis.length)];
      
      
      const journalButtons = journals.map((journal) => {
        const { title, _id} = journal;
        const buttonCaption = `${randomBookEmoji} ${title}`;

        return [{
          text: buttonCaption,
          callback_data: `read_journal_${_id}`, 
        }];
      });

      
      const backButton = [{
        text: '🔙 Back to Main Menu',
        callback_data: 'back_to_main_menu',
      }];
   
      journalButtons.push(backButton);

      const journalKeyboard = {
        reply_markup: {
          inline_keyboard: journalButtons,
        },
      };

  
    bot.deleteMessage(chatId, stickerMessage.message_id);
    bot.sendMessage(chatId, 'Choose one of your journals to read!', journalKeyboard);
      
  } 

  else if (data === 'journal') {
    const featuresKeyboard = {
      reply_markup: {
        inline_keyboard: [
          [
            
            { text: '📖 Create Journal', callback_data: 'start_journal' },
            { text: '📝 Read Journal', callback_data: 'read_journals' },
          ],
          [
            { text: '🔙 Back to Main', callback_data: 'back_to_main_menu' },
          ],
        ],
      },
    };
    const welcomeMessage = `
      🚀 Let's reflect on this wonderful day 😊`;
    
      bot.sendMessage(chatId, welcomeMessage, featuresKeyboard);

  }
  else if (data === 'finish_journal') {
   
    if (!userJournalData[chatId]) {
      bot.sendMessage(chatId, 'Data not found. Please create your journal again.');
      return;
    }
    if (!userJournalData[chatId].title || !userJournalData[chatId].content) {
      bot.sendMessage(chatId, 'Please provide both title and content before creating the journal.');
      return;
    }
  
    const title = userJournalData[chatId].title;
    const content = userJournalData[chatId].content;
    const voiceId = userJournalData[chatId].voice ;
    const photoId = userJournalData[chatId].photo ;

    const userId = query.from.id;
    const stickerFileId = 'CAACAgIAAxUAAWU7PieAdiJwD5KEygOLZNzZpIE4AAI8LAACYZc4S9VnxQFAzlttMAQ';
    const stickerMessage = await bot.sendSticker(chatId, stickerFileId);
    
    const response = await createJournal(title, content, userId, voiceId, photoId);
    

    if (response.data.statusCode === '500'){

      const optionsKeyboard = {
        reply_markup: {
          inline_keyboard: [
            [
              {
                text: 'Sign Up',
                callback_data: 'sign_up_clicked',
              },
              {
                text: '💬 Chat',
                callback_data: 'start_chat',
              }
              
            ],
          ],
        },
      };

      bot.sendMessage(chatId, response.data.message, optionsKeyboard);
    }
    if (response.data.statusCode === '200'){
    bot.deleteMessage(chatId, stickerMessage.message_id);

      const successJournal  = await bot.sendMessage(chatId, "Added your journal successfully")
     
     
      const featuresKeyboard = {
        reply_markup: {
          inline_keyboard: [
            [
              {
                text: '📸 Read Insights',
                callback_data: 'read_blogs_clicked',
              },
              { text: '📝 Read Journal', callback_data: 'read_journals' },
            ]
          ],
        },
      };
      const welcomeMessage = `
         Let's read journals or read some insights! 😊`;
         bot.deleteMessage(chatId, successJournal.message_id);
        bot.sendMessage(chatId, welcomeMessage, featuresKeyboard);
    }
   
  
  }
  else if (data === 'start_chat') {
    startChatProcess(chatId);
  } 
});


bot.onText(/(.+)/, async (msg, match) => {
  const chatId = msg.chat.id;
  const userId = msg.from.id;
  const text = match[1];

  const state = userStates[chatId];

  if (state === ConversationState.SIGNUP_FIRST_NAME) {
    registrationData[userId].firstName = text;
    bot.sendMessage(chatId, 'Thank you! Now, please enter your last name:');
    userStates[chatId] = ConversationState.SIGNUP_LAST_NAME;
  } 

  else if (state === ConversationState.SIGNUP_LAST_NAME) {
    registrationData[userId].lastName = text;
    const generatedPassword = generatePassword();
    const stickerFileId = 'CAACAgIAAxUAAWU7PifuAAG6IYAojciURawVU-DCbgACRDAAAnKWOEsFrs68HEJi_DAE';
    const stickerMessage = await bot.sendSticker(chatId, stickerFileId);
    
    function normalizePhoneNumber(input) {
      var phoneNumber = input.replace(/\D/g, '');
      if (!phoneNumber.startsWith('251')) {
          phoneNumber = '251' + phoneNumber;
      }
  
      return phoneNumber;
  }

    const registrationPayload = {
      phoneNumber: `+${normalizePhoneNumber(registrationData[userId].phoneNumber)}`,
      firstName: registrationData[userId].firstName,
      lastName: registrationData[userId].lastName,
      password: generatedPassword,
      isVerified: true
    };
  

    const registrationResult = await signup(registrationPayload, userId);

    if (registrationResult === 200) {
      bot.deleteMessage(chatId, stickerMessage.message_id);
      const featuresKeyboard = {
        reply_markup: {
          inline_keyboard: [
            [
              { text: '📖 Journal', callback_data: 'journal' },
              { text: '📝 Saved Insights', callback_data: 'saved_insights' },
            ],
            [
              { text: '📸 Read Insights ', callback_data: 'read_blogs_clicked' },
              {
                text: '💬 Chat',
                callback_data: 'start_chat',
              },
            ],
          ],
        },
      };
    
      const welcomeMessage = `
      Welcome ${registrationData[userId].firstName}, 🌸 
      You are now ready to access the following features:
      Have fun exploring! If you have any questions or need assistance, feel free to ask me. 😊
      `;

      bot.sendMessage(chatId, welcomeMessage, featuresKeyboard);
    } else {
      bot.sendMessage(chatId, `Registration failed.`);
    }

    setTimeout(() => {
      bot.deleteMessage(chatId, msg.message_id);
    }, 5 * 60 * 1000); // 5 minutes

    delete registrationData[userId];
    userStates[chatId] = ConversationState.NONE;
  }

  if (state === ConversationState.LOGIN_PASSWORD) {
    
    const stickerFileId = 'CAACAgIAAxUAAWU7PifuAAG6IYAojciURawVU-DCbgACRDAAAnKWOEsFrs68HEJi_DAE';
    const stickerMessage = await bot.sendSticker(chatId, stickerFileId);

    registrationData[chatId].password = generatePassword();

    const loginPayload = {
      phoneNumber: `+${registrationData[chatId].phoneNumber}`,
      password: registrationData[chatId].password,
    };
    
    const loginResult = await login(loginPayload, userId);
   
    if (loginResult === 200) {
      
      bot.deleteMessage(chatId, stickerMessage.message_id);
      
      const featuresKeyboard = {
        reply_markup: {
          inline_keyboard: [
            [
              { text: '📖 Journal', callback_data: 'journal' },
              { text: '📝 Saved Insights', callback_data: 'saved_insights' },
            ],
            [
              { text: '📸 Read Insights ', callback_data: 'read_blogs_clicked' },
              { text: '💬 Chat', callback_data: 'start_chat' },
            ],
          ],
        },
      };
    
      const welcomeMessage = `
      🚀 Welcome to Adot! 🚀   🎉 Login successful! 🎉  
      You are now ready to access the following features:
      Have fun exploring! If you have any questions or need assistance, feel free to ask. 😊
      `;

      bot.sendMessage(chatId, welcomeMessage, featuresKeyboard);
    } else {
      bot.sendMessage(chatId, 'Login failed. Please try again later.');
    }
   
    delete registrationData[chatId];
    userStates[chatId] = ConversationState.NONE;
  }
  if (state === ConversationState.ADDING_JOURNAL) {
    if (!userJournalData[chatId]) {
      userJournalData[chatId] = {};
    }
    userJournalData[chatId].title = text;
    bot.sendMessage(chatId, 'So, How was your day?');
    userStates[chatId] = ConversationState.ADDING_JOURNAL_CONTENT;
  } 
  else if (state === ConversationState.ADDING_JOURNAL_CONTENT) {
    if (!userJournalData[chatId]) {
      userJournalData[chatId] = {};
    }
    userJournalData[chatId].content = text;
    
    const keyboard = {
      inline_keyboard: [
        [{ text: '🎤 Record your Voice', callback_data: 'record_voice' }],
        [{ text: '🎥 Add Image', callback_data: 'add_image' }],
        [{ text: '✅ Finish', callback_data: 'finish_journal' }],
      ],
    };
    bot.sendMessage(chatId, 'Do you want to record voice or add an image? 💌', { reply_markup: keyboard });
  }
  else if (state === ConversationState.START_CHAT) {

    let userQuestion = text;
    let chatHistoryObj = [];
  
    function getUserInputWithTimeout(timeout) {
      return new Promise((resolve) => {
          let userInputReceived = false;
          function getUserInput() {
              setTimeout(() => {
                  userInputReceived = true;
                  return text 
              }, 5000);  
          }
  
          getUserInput();
  
          setTimeout(() => {
              if (!userInputReceived) {
                  resolve(null); 
              }
          }, timeout);
      });
  }
  
async function handleConversation(userQuestion) {
      const stickerFileId = 'CAACAgIAAxUAAWVEtg-r-p81nJ4m3DWGOoCO33dCAAIHAQACK15TCxVRnorAEhLAMwQ';

      while (conversationActive) {
          const chatData = {
              userQuestion,
              chatHistoryObj,
          };

          const stickerMessage = await bot.sendSticker(chatId, stickerFileId);
          const reply = await chat(chatData);
          const chatHistoryObjResponse = reply.data.data.chatHistoryObj;

          if (chatHistoryObjResponse.length > 0) {
              const [prevQuestion, botResponse] = chatHistoryObjResponse[chatHistoryObjResponse.length - 1];
              
              if (botResponse) {
                const keyboard = {
                  inline_keyboard: [
                    [{ text: '🔙 Back to Main', callback_data: 'back_to_main_chat' }],
                  ],
                };
                bot.deleteMessage(chatId, stickerMessage.message_id);
                bot.sendMessage(chatId, `${botResponse}`, { reply_markup: keyboard });
            }
              
            userResponse = await getUserInputWithTimeout(30000); 
         
            if (userResponse) {
              userQuestion = userResponse;
              }
              else {
              
              bot.sendMessage(chatId, "I'm sorry, I didn't receive a response. Type 'stop' to end the conversation.");
              }


              chatHistoryObj = chatHistoryObjResponse;
          } else {
              console.error('Invalid response from the chat function');
              conversationActive = false;
              bot.sendMessage(chatId, "I'm sorry, I didn't receive a response. Type 'stop' to end the conversation.");
          }
      }
  }
  handleConversation(userQuestion);

  }
  
});
 
bot.on('voice', async (msg) => {
  const chatId = msg.chat.id;
  if (userStates[chatId] === ConversationState.ADD_VOICE) {
    const voiceFileId = msg.voice.file_id;

    const voiceUrl = `http://api.telegram.org/bot${process.env.BOT_TOKEN}/getFile?file_id=${voiceFileId}`;
    
    userJournalData[chatId].voice = voiceUrl
    const voiceSucc = await bot.sendMessage(chatId, 'Voice recorded successfully!');

    userStates[chatId] = ConversationState.ADDING_JOURNAL;
    
  
    const keyboard = {
      inline_keyboard: [
        [{ text: '🎥 Add Image', callback_data: 'add_image' }],
        [{ text: '✅ Finish', callback_data: 'finish_journal' }],
      ],
    };
    bot.sendMessage(chatId, 'Do you want to add an image? 💭', { reply_markup: keyboard });
   
    setTimeout(() => {
      bot.deleteMessage(chatId, voiceSucc.message_id);
    }, 1000);
  }
});

bot.on('photo', async (msg) => {
  const chatId = msg.chat.id;
  if (userStates[chatId] === ConversationState.ADD_IMAGE) {
    const imageFileId = msg.photo[2].file_id;

    const imageUrl = `http://api.telegram.org/bot${process.env.BOT_TOKEN}/getFile?file_id=${imageFileId}`;
    
    userJournalData[chatId].photo = imageUrl
    const imageSucc = await bot.sendMessage(chatId, 'Photo added successfully!');

    userStates[chatId] = ConversationState.ADDING_JOURNAL;
    const keyboard = {
      inline_keyboard: [
        [{ text: '✅ Finish', callback_data: 'finish_journal' }],
      ],
    };
    bot.sendMessage(chatId, 'Let\'s save your reflection!', { reply_markup: keyboard });
    
    setTimeout(() => {
      bot.deleteMessage(chatId, imageSucc.message_id);
    }, 1000);
  }
});

bot.onText(/\/start/, (msg) => {
  const chatId = msg.chat.id;

  const botInfo = `
  *Adot: **Welcome to Your Pregnancy Companion bot!*

  🌸🤰👶 Hello, lovely! I'm here to guide you on your incredible journey to motherhood. As your pregnancy companion, I'm here to provide you with information, support, and a little bit of joy along the way.

  🌼 *What I can do for you:* 🌼

  - *Personalized Insights:* Get tailored information and insights based on your pregnancy stage and preferences. We're here to answer your questions and provide you with expert advice. 🧘‍♀️

  - *Journal Your Journey:* Capture and cherish every precious moment with our customizable journaling tools. Document your thoughts, emotions, and milestones in a way that's uniquely yours!  📅

  - *Q&A Channel:* Connect with our community and pregnancy experts on our dedicated Telegram channel. Have all your burning questions answered by knowledgeable professionals. 🤔
  
  🌟 Feel free to chat with me anytime, and together, we'll make your pregnancy experience truly special. *You're not alone on this beautiful journey!*
  `;

  bot.sendMessage(chatId, botInfo, { parse_mode: 'Markdown'});

  const optionsKeyboard = {
    
    
    reply_markup: {
      inline_keyboard: [
        [
          { text: '🇬🇧 English', callback_data: 'switch_language_en' },
          { text: '🇪🇹 አማርኛ', callback_data: 'switch_language_am' },
        ],
        [
          {
            text: '📸 Read Insights',
            callback_data: 'read_blogs_clicked',
          },
          {
            text: 'Sign Up',
            callback_data: 'sign_up_clicked',
          },
          {
            text: '💬 Chat',
            callback_data: 'start_chat',
          }
        ],
      ],
    },
  };
  bot.sendMessage(chatId, 'Select an option:', optionsKeyboard);
});

bot.onText(/\/help/, (msg) => {
  const chatId = msg.chat.id;
  bot.sendMessage(chatId, 'If you need help or assistance using our bot, Please reach out to contact-adot@a2sv.org');
});

bot.onText(/\/about/, (msg) => {
  const chatId = msg.chat.id;
  bot.sendMessage(chatId, 'This bot is powered by A2SV.');
});
