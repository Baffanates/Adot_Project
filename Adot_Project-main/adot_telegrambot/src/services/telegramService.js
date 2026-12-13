
const axios = require('axios');
require('dotenv').config();
const FormData = require('form-data');

backendApiUrl = process.env.BACKEND_API_URL

const botToken = process.env.BOT_TOKEN;
const stickerSetName = 'PlushBabyBunny';  

const apiUrl = `https://api.telegram.org/bot${botToken}/getStickerSet?name=${stickerSetName}/`;

async function saveInsight(payload, userId) {
  try {
    try {
      const sessionGetResponse = await axios.get(`${backendApiUrl}api/session/user/${userId}`);
      accessToken = sessionGetResponse.data.data.accessToken;
  
      userObjectId = await getProfile(accessToken);
    } catch (error) {
      return {
          statusCode: '500',
          message: 'Please log in or register to save an insight.',
      };
    }
    
    const headers = {
      Authorization: `Bearer ${accessToken}`
    };
    const response = await axios.put(`${backendApiUrl}api/updateProfile`, payload, {headers});
    return response

  } catch (error) {
    console.error('Saving failed:', error);
  }
  return { success: false };
}

async function getProfile(accessToken) {
  const headers = {
    Authorization: `Bearer ${accessToken}`
  };

  const userProfile = await axios.get(`${backendApiUrl}api/profile`, {headers});
  return userProfile.data.data.user._id
}

async function createJournal(title, content, userId, voiceId, photoId) {
  let accessToken, userObjectId;

  try {
    const sessionGetResponse = await axios.get(`${backendApiUrl}api/session/user/${userId}`);
    accessToken = sessionGetResponse.data.data.accessToken;

    userObjectId = await getProfile(accessToken);
  } catch (error) {

    return {
      data: {
        statusCode: '500',
        message: 'Please log in or register to use the journal feature.',
      }
    };
  }

  const formData = new FormData();
  formData.append('title', title);
  formData.append('userId', userObjectId);
  formData.append('content', content);
  if (photoId) formData.append('imageUrl', photoId);
  if (voiceId) formData.append('voiceUrl', voiceId);

  const headers = {
    Authorization: `Bearer ${accessToken}`,
    ...formData.getHeaders(),
  };

  try {
    const response = await axios.post(`${backendApiUrl}api/journal/create`, formData, {
      headers,
    });
    return response;
  } catch (error) {
    return error; 
  }
}


  async function getJournal(userId) {
    try {
      const sessionGetResponse = await axios.get(`${backendApiUrl}api/session/user/${userId}`);
      accessToken = sessionGetResponse.data.data.accessToken;
  
      userObjectId = await getProfile(accessToken);
    } catch (error) {
      return {
          statusCode: '500',
          message: 'Please log in or register to use the journal feature.',
      };
    }
    
    console.log(userObjectId)
    const headers = {
      Authorization: `Bearer ${accessToken}`
    };
  
    const response = await axios.get(`${backendApiUrl}api/journal` , {headers});
    console.log(response)
  
    return response.data.data
      
  }

   
  async function fetchJournal(journalId, userId) {
    const sessionGetResponse = await axios.get(`${backendApiUrl}api/session/user/${userId}`);
    const accessToken = sessionGetResponse.data.data.accessToken;
  
    userObjectId = await getProfile(accessToken)
    const headers = {
      Authorization: `Bearer ${accessToken}`
    };
  
    const response = await axios.get(`${backendApiUrl}api/journal/${journalId}`, {headers});
    console.log(response);
    return response.data.data;
  }
  
  async function getStickerSetInfo() {
    const response = await axios.get(apiUrl);
    return response
}

async function getVoiceInfo(voiceUrl) {
  const response = await axios.get(voiceUrl);
  return response
}
async function getImageInfo(imageUrl) {
  const response = await axios.get(imageUrl);
  return response
  
}

async function getSticker(fileId) {
  const response = await axios.get(`${apiUrl}${fileId}`);
  return response
  
}

async function fetchCategories() {
  
  const response = await axios.get(`${backendApiUrl}api/web/category`);
  return response.data.data;
}

async function fetchCategoriesbyRank() {
  
  const response = await axios.get(`${backendApiUrl}api/web/categories/active/by-rank`);
  return response.data.data;
}

async function fetchCategoriesbyDate() {
  
  const response = await axios.get(`${backendApiUrl}api/web/category`);
  return response.data.data;
}

async function fetchCategoriesbyTopic() {
  
  const response = await axios.get(`${backendApiUrl}api/web/category`);
  return response.data.data;
}

async function fetchTopics(category) {
  const response = await axios.get(`${backendApiUrl}api/web/topic/category/${category}`);
  return response.data.data;
}

async function fetchInsights(topic) {
  const response = await axios.get(`${backendApiUrl}api/web/insight/bytopic/${topic}`);
  return response.data.data;
}

async function fetchSavedInsights(userId) {
  try {
    const sessionGetResponse = await axios.get(`${backendApiUrl}api/session/user/${userId}`);
    accessToken = sessionGetResponse.data.data.accessToken;

    userObjectId = await getProfile(accessToken);
  } catch (error) {
    return {
        statusCode: '500',
        message: 'Please log in or register to use the journal feature.',
    };
  }
  const headers = {
    Authorization: `Bearer ${accessToken}`
  };
    
  const response = await axios.get(`${backendApiUrl}api/insight/saved`, {headers});
  return response.data.data;
}

async function signup(payload, userId) {
  try {
    const response = await axios.post(`${backendApiUrl}api/signup`, payload);
  
    if (response.status === 200) {
      const sessionData = {
        userId: userId,
        accessToken: response.data.data.tokens.accessToken,
        refreshToken: response.data.data.tokens.refreshToken,
      };

      try {
      const sessionCreateResponse = await axios.post(`${backendApiUrl}api/session/create`, sessionData);
  
      if (sessionCreateResponse.status === 200) {
        return sessionCreateResponse.status;
      } 
      else {
        console.error('Failed to create a session:', sessionCreateResponse.statusText);
      }
    }
       catch (sessionCreateResponse) {
          console.error('Failed to create a session');
        }
    }
  } catch (error) {
    console.error('Registration failed:', error);
  }
  return { success: false };
}

async function login(payload, userId) {
  try {
    const loginResponse = await axios.post(`${backendApiUrl}api/login`, payload);
    
    if (loginResponse.status === 200) {
      const sessionData = {
        userId: userId,
        accessToken: loginResponse.data.data.tokens.accessToken,
        refreshToken: loginResponse.data.data.tokens.refreshToken,
      };
    
         
          try {
          const sessionCreateResponse = await axios.post(`${backendApiUrl}api/session/create`, sessionData);
          if (sessionCreateResponse.status === 200) {
            return sessionCreateResponse.status;
          } 
          else {
            console.error('Failed to create a session:', sessionCreateResponse.statusText);
          }
        }
       catch (sessionCreateResponse) {
          console.error('Failed to create a session');
        }
    } else {
      console.error('Failed to log in:', loginResponse.statusText);
    }
  } catch (loginError) {
    console.error('Failed to log in:', loginError);
  }
  delete loginResponse; 
  return { success: false };
  
}

async function fetchInsightId(insight) {
  const response = await axios.get(`${backendApiUrl}api/web/insight/${insight}`);
  console.log(response, "response")
  return response.data.data;
}

async function chat(payload) {
  try {
    const response = await axios.post(`${backendApiUrl}api/chat`, payload);
    if (response.status === 200) {
      return response;
    }
  } catch (error) {
    console.error('chat failed:', error);
  }
  return { success: false };
}


  
 
module.exports = {
  fetchCategories,
  fetchTopics,
  fetchInsights,
  fetchInsightId,
  getStickerSetInfo,
  signup,
  login,
  getSticker,
  createJournal,
  getJournal,
  getVoiceInfo,
  fetchJournal,
  getImageInfo,
  chat,
  fetchSavedInsights,
  saveInsight,
  fetchCategoriesbyRank,
  fetchCategoriesbyDate,
  fetchCategoriesbyTopic
};





