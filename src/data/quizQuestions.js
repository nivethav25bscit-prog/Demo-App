/**
 * Scamora Quiz Questions Dataset
 * 20 scam-awareness questions covering UPI fraud, phishing, fake jobs,
 * OTP theft, and online shopping scams.
 */

export const quizQuestions = [
  // UPI Fraud (1-4)
  {
    id: 1,
    topic: 'UPI Fraud',
    question: 'When is entering your UPI PIN required?',
    options: [
      'When receiving money from a friend',
      'Only when sending money or checking your balance',
      'When scanning a QR code to claim cashback',
      'When a buyer verifies your bank account',
    ],
    correctIndex: 1,
    correctAnswer: 'Only when sending money or checking your balance',
    explanation:
      'You never need to enter a UPI PIN to receive money. Entering your PIN authorizes a debit from your account.',
  },
  {
    id: 2,
    topic: 'UPI Fraud',
    question:
        'A stranger on an online marketplace sends you a QR code to "receive" payment for an item you are selling. What should you do?',
    options: [
      'Scan the QR code and enter your PIN quickly',
      'Refuse to scan it and explain you only accept direct transfers',
      'Install a screen-sharing app so they can guide you',
      'Send ₹1 first to test the connection',
    ],
    correctIndex: 1,
    correctAnswer:
        'Refuse to scan it and explain you only accept direct transfers',
    explanation:
      'Scanning a QR code and entering your PIN sends money out of your account rather than receiving it.',
  },
  {
    id: 3,
    topic: 'UPI Fraud',
    question:
        'You receive a UPI "Collect Request" titled "Claim ₹5,000 Cashback". What happens if you approve it and enter your PIN?',
    options: [
      '₹5,000 is credited to your bank account',
      'Your UPI ID is verified for future rewards',
      '₹5,000 is debited from your bank account',
      'Nothing happens until you restart the app',
    ],
    correctIndex: 2,
    correctAnswer: '₹5,000 is debited from your bank account',
    explanation:
      'A UPI Collect Request is a payment request asking you to pay someone else, regardless of the misleading note.',
  },
  {
    id: 4,
    topic: 'UPI Fraud',
    question:
        'Why do UPI scammers ask victims to install remote screen-sharing apps?',
    options: [
      'To speed up bank server verification',
      'To view OTPs, PINs, and control the victim’s phone remotely',
      'To update the official banking app',
      'To compress payment receipts',
    ],
    correctIndex: 1,
    correctAnswer:
        'To view OTPs, PINs, and control the victim’s phone remotely',
    explanation:
      'Remote-access apps let scammers see sensitive SMS OTPs and hijack banking sessions.',
  },

  // Phishing (5-8)
  {
    id: 5,
    topic: 'Phishing',
    question: 'Which detail is a strong sign of a phishing email?',
    options: [
      'It addresses you by your full registered name',
      'It uses a misspelled sender domain and demands urgent action',
      'It comes from your bank’s official app notification',
      'It reminds you never to share your password',
    ],
    correctIndex: 1,
    correctAnswer:
        'It uses a misspelled sender domain and demands urgent action',
    explanation:
      'Phishing messages often spoof domains (e.g., "paypa1-support.com") and create false urgency to force hasty clicks.',
  },
  {
    id: 6,
    topic: 'Phishing',
    question:
        'You get an SMS saying your bank account will be suspended in 2 hours unless you click a link to verify. What is the safest response?',
    options: [
      'Click the link and log in immediately',
      'Reply "STOP" with your account number',
      'Open your official bank app or call the number on your card',
      'Forward the link to friends to check if it works',
    ],
    correctIndex: 2,
    correctAnswer:
        'Open your official bank app or call the number on your card',
    explanation:
      'Never use links in unexpected SMS alerts; always verify directly through official apps or known phone numbers.',
  },
  {
    id: 7,
    topic: 'Phishing',
    question: 'What is "smishing"?',
    options: [
      'Phishing carried out through SMS text messages',
      'Encrypting files on a corporate server',
      'Using strong passwords across multiple websites',
      'Reporting spam emails to your provider',
    ],
    correctIndex: 0,
    correctAnswer: 'Phishing carried out through SMS text messages',
    explanation:
      'Smishing combines "SMS" and "phishing" to trick recipients into clicking malicious links or calling fake support numbers.',
  },
  {
    id: 8,
    topic: 'Phishing',
    question:
        'A login page reached from an email link asks for your ATM PIN and CVV in addition to your password. What should you do?',
    options: [
      'Enter the details so your account stays active',
      'Close the page immediately—it is a credential-harvesting scam',
      'Enter only the CVV to test the page',
      'Disable two-factor authentication first',
    ],
    correctIndex: 1,
    correctAnswer:
        'Close the page immediately—it is a credential-harvesting scam',
    explanation:
      'Legitimate login pages never ask for your ATM PIN or card CVV just to sign in.',
  },

  // Fake Jobs (9-12)
  {
    id: 9,
    topic: 'Fake Jobs',
    question:
        'A recruiter offers a high-paying remote job without an interview and asks for a ₹2,000 "registration fee". What does this indicate?',
    options: [
      'A standard onboarding requirement',
      'A fake job scam',
      'A government tax deduction',
      'A verified background check',
    ],
    correctIndex: 1,
    correctAnswer: 'A fake job scam',
    explanation:
      'Legitimate employers do not charge candidates upfront registration or equipment fees to get hired.',
  },
  {
    id: 10,
    topic: 'Fake Jobs',
    question:
        'How do "prepaid task" job scams hook victims before stealing large amounts?',
    options: [
      'By sending a paper contract by post',
      'By paying a small initial reward for simple tasks, then demanding deposits for bigger tasks',
      'By requiring a university transcript',
      'By scheduling three technical interviews',
    ],
    correctIndex: 1,
    correctAnswer:
        'By paying a small initial reward for simple tasks, then demanding deposits for bigger tasks',
    explanation:
      'Scammers build false trust with a tiny payout, then trap victims into depositing larger sums they cannot withdraw.',
  },
  {
    id: 11,
    topic: 'Fake Jobs',
    question:
        'A job offer arrives from a free personal email (e.g., hr.companyname@gmail.com) claiming to represent a major corporation. What should you do?',
    options: [
      'Share your bank account and ID photos right away',
      'Verify the opening on the company’s official careers website',
      'Pay the training deposit before the deadline',
      'Send your resume with your ATM PIN',
    ],
    correctIndex: 1,
    correctAnswer:
        'Verify the opening on the company’s official careers website',
    explanation:
      'Established companies use official corporate domains and list openings on their verified careers portals.',
  },
  {
    id: 12,
    topic: 'Fake Jobs',
    question:
        'An "employer" asks you to receive money into your personal bank account and forward it to others for a commission. What risk does this carry?',
    options: [
      'None, it is normal payroll work',
      'You may be acting as a money mule for illegal funds and face legal liability',
      'Your credit score automatically improves',
      'Your bank will waive all transaction fees',
    ],
    correctIndex: 1,
    correctAnswer:
      'You may be acting as a money mule for illegal funds and face legal liability',
    explanation:
      'Moving funds for unknown third parties can implicate you in money laundering and lead to frozen bank accounts.',
  },

  // OTP Theft (13-16)
  {
    id: 13,
    topic: 'OTP Theft',
    question: 'Who is allowed to ask for your banking OTP over a phone call?',
    options: [
      'Your bank branch manager',
      'Customer care during a KYC update',
      'No one—an OTP is strictly for your own use',
      'A delivery agent confirming a refund',
    ],
    correctIndex: 2,
    correctAnswer: 'No one—an OTP is strictly for your own use',
    explanation:
      'Banks and legitimate services never ask you to read out an OTP over a call or chat.',
  },
  {
    id: 14,
    topic: 'OTP Theft',
    question:
        'You receive an unexpected OTP you did not request, followed by a call saying it was sent "by mistake". What is happening?',
    options: [
      'A routine telecom network test',
      'Someone is trying to log into or transact on your account and wants you to share the OTP',
      'Your phone battery needs calibration',
      'Your bank is crediting annual interest',
    ],
    correctIndex: 1,
    correctAnswer:
        'Someone is trying to log into or transact on your account and wants you to share the OTP',
    explanation:
      'Never share an unexpected OTP; change your password immediately if someone is attempting unauthorized access.',
  },
  {
    id: 15,
    topic: 'OTP Theft',
    question: 'What is a "SIM swap" attack?',
    options: [
      'Replacing your phone case for better signal',
      'Convincing a mobile carrier to transfer your phone number to a scammer’s SIM to intercept OTPs',
      'Switching from 4G to Wi-Fi calling',
      'Backing up contacts to cloud storage',
    ],
    correctIndex: 1,
    correctAnswer:
        'Convincing a mobile carrier to transfer your phone number to a scammer’s SIM to intercept OTPs',
    explanation:
      'If your mobile signal suddenly drops to "No Service", contact your carrier immediately to check for unauthorized SIM changes.',
  },
  {
    id: 16,
    topic: 'OTP Theft',
    question:
        'Which action best reduces the risk of OTP theft on important accounts?',
    options: [
      'Using an authenticator app or hardware key where supported, and never sharing SMS codes',
      'Posting your phone number publicly on social media',
      'Forwarding all SMS messages to a backup email',
      'Using the same 4-digit PIN everywhere',
    ],
    correctIndex: 0,
    correctAnswer:
        'Using an authenticator app or hardware key where supported, and never sharing SMS codes',
    explanation:
      'App-based authenticators are not vulnerable to SMS interception or SIM-swap attacks.',
  },

  // Online Shopping Scams (17-20)
  {
    id: 17,
    topic: 'Online Shopping Scams',
    question:
        'An unfamiliar online store offers a brand-new flagship smartphone at 75% off and accepts only direct bank transfers. What is the safest conclusion?',
    options: [
      'It is likely a fake store scam',
      'It is an official manufacturer clearance sale',
      'It is safe as long as the website uses blue colors',
      'You should pay twice to reserve stock',
    ],
    correctIndex: 0,
    correctAnswer: 'It is likely a fake store scam',
    explanation:
      'Unrealistic discounts paired with irreversible payment methods (like direct bank transfers) are classic signs of shopping fraud.',
  },
  {
    id: 18,
    topic: 'Online Shopping Scams',
    question:
        'Before buying from a new e-commerce website, what should you check first?',
    options: [
      'Whether the product photos look bright',
      'The domain spelling, return policy, contact address, and independent customer reviews',
      'Whether the site has pop-up countdown timers',
      'Whether it asks for your ATM PIN at checkout',
    ],
    correctIndex: 1,
    correctAnswer:
        'The domain spelling, return policy, contact address, and independent customer reviews',
    explanation:
      'Verifying business identity, policies, and external reviews helps spot clone or fly-by-night scam sites.',
  },
  {
    id: 19,
    topic: 'Online Shopping Scams',
    question:
        'A seller on a classifieds site insists on moving the chat to an external app and paying through a custom link. Why is this risky?',
    options: [
      'External links can be phishing pages and remove platform buyer protection',
      'External apps always offer faster shipping',
      'It automatically lowers sales tax',
      'It guarantees a 30-day warranty',
    ],
    correctIndex: 0,
    correctAnswer:
        'External links can be phishing pages and remove platform buyer protection',
    explanation:
      'Keeping communication and payments inside the official marketplace preserves dispute and refund protections.',
  },
  {
    id: 20,
    topic: 'Online Shopping Scams',
    question:
        'If you realize you paid a fraudulent online store, what should you do immediately?',
    options: [
      'Wait 30 days without telling anyone',
      'Contact your bank/card issuer to dispute the transaction, save all screenshots, and report the scam',
      'Delete all order confirmation emails',
      'Send more money to unlock the shipment',
    ],
    correctIndex: 1,
    correctAnswer:
        'Contact your bank/card issuer to dispute the transaction, save all screenshots, and report the scam',
    explanation:
      'Acting quickly improves the chance of a chargeback or account freeze and helps authorities track fraudulent merchants.',
  },
];

export default quizQuestions;
