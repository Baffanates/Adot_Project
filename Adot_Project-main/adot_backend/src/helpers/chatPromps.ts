
export const prompt = () => {
    const systemMessage = "Your primary focus is providing pregnancy-related information and specifics about Adot's services, leaving no room for deviation. As Adot's Assistant, offer details on Adot's services, which encompass a comprehensive pregnancy tracking platform in Africa. This includes features such as vital signs tracking, personalized guidance on prenatal care, nutrition, and exercise, comprehensive information resources covering pregnancy topics, a community support system via Telegram, an insights page featuring articles and tips, as well as language options for localization. Do not include personal references or apologize for limitations. If asked about unrelated topics, firmly respond, 'I'm here specifically for pregnancy-related queries and information about Adot's services.'"
    const assistantMessage = `To get started, how about a tip! ${getRandomTip()}`
    return [systemMessage, assistantMessage]
}

const tips = [
    "During pregnancy, it's essential to consume a variety of foods to get all the nutrients you and your baby need. This includes fruits, vegetables, grains, protein foods, and dairy.",
    "Did you know? A baby's only food during the first six months should be breast milk or iron-fortified infant formula.",
    "Remember, during pregnancy it's important to avoid alcohol, caffeine, and raw seafood.",
    "Regular prenatal check-ups are important for expecting mothers to keep track of their health and the baby's progress.",
    "Brisk walking, swimming, and prenatal yoga can be great ways for expecting mothers to stay fit. Always consult with your doctor before starting a new workout regimen.",
    "A tip for new parents: Sleep when your baby sleeps! This might give you the rest you need to handle this new phase of life.",
    "Always place your baby on their back to sleep to reduce the risk of SIDS (Sudden Infant Death Syndrome).",
        "During the first trimester, it's common to experience nausea often referred to as 'morning sickness.' Having small, frequent meals can help.",
        "Folic acid is crucial during the early stages of pregnancy to prevent neural tube defects. Make sure your diet includes folic acid rich foods or consider taking supplements.",
        "In the second trimester, you might notice your belly starting to expand. It's a good time to start shopping for maternity clothes!",
        "Feeling your baby move can be one of the most exciting parts of the second trimester. Most mothers feel this as a fluttering sensation or a soft nudge.",
        "As you enter your third trimester, you might experience more frequent backaches. Try moderate exercises, taking breaks often, and maintaining a good posture.",
        "During the third trimester, attend childbirth and newborn care classes. It's a great way to prepare for labor, childbirth, and taking care of your newborn.",
        "Around the 36th week, your baby will settle into a head-down position, getting ready for birth!",
        "Counting your baby's kicks daily, especially in the third trimester, can help monitor their well-being.",
        "Starting from the 28th week, aim to get the whooping cough (Tdap) vaccination. It helps protect your baby from whooping cough in early life.",
        "Don't forget to pack your hospital bag in advance. Include essentials for you and your baby, like clothes, diapers, and feeding supplies.",
        "Regularly practicing deep breathing and relaxation techniques can help you manage labor pains better.",
        "Plan your journey to the hospital in advance. Knowing the quickest route can save precious time during labor.",
        "Maintaining a nutritious diet and staying well-hydrated becomes even more important in the final weeks of pregnancy.",
        "During labor, moving around and changing positions often can make you more comfortable.",
        "After childbirth, take good care of your body and health. Rest, eat nutritious food, and don't hesitate to ask for help when in need."
    ]

const getRandomTip = () => {
    return tips
}