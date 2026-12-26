/// Edit these three values once; every legal page uses them.
const kBusinessName = 'BlazeStack';
const kSupportEmail = 'shikhar11x@gmail.com';
const kJurisdiction = 'Gurgaon, India';
const kLegalUpdated = '26 December 2026';

class LegalSection {
  const LegalSection(this.heading, this.body);
  final String heading;
  final String body;
}

class LegalDoc {
  const LegalDoc(this.slug, this.title, this.intro, this.sections);
  final String slug;
  final String title;
  final String intro;
  final List<LegalSection> sections;
}

const legalDocs = <LegalDoc>[
  LegalDoc(
    'privacy',
    'Privacy Policy',
    'BookMyGroom is operated by $kBusinessName ("we", "us"). This policy explains what we collect, why, and the choices you have.',
    [
      LegalSection(
        'What we collect',
        'Account: your name and email address.\n\nBookings: services, stylist, date and time, studio, price, coupon and payment method.\n\nPayments: online payments are handled by Razorpay. We do not see or store your card, UPI or bank details. We keep the payment status and reference IDs.\n\nReviews: ratings, optional comments and optional photos you choose to upload.\n\nLoyalty: points earned from completed visits.\n\nDevice: a notification token so we can send booking updates.',
      ),
      LegalSection(
        'How we use it',
        'To create and manage your bookings, process payments, check you in at the studio, send confirmations and reminders, show your loyalty points, and show verified ratings for stylists. We do not sell your personal data and we do not use it for third-party advertising.',
      ),
      LegalSection(
        'Who processes it for us',
        'Supabase (database and sign-in), Razorpay (payments) and Google Firebase (push notifications). They process data only to provide their service to us.',
      ),
      LegalSection(
        'Camera and photos',
        'The camera is used only by studio staff to scan check-in codes. Photos are used only if you attach one to a review. Review photos are stored privately.',
      ),
      LegalSection(
        'Notifications',
        'We send booking confirmations, check-in and queue updates, a reminder about an hour before your appointment, and a review request after your visit. You can turn notifications off in your phone settings.',
      ),
      LegalSection(
        'Keeping and deleting your data',
        'We keep your data while your account is active. You can delete your account any time from Profile, then Delete account. This permanently removes your account, bookings, reviews, points and device tokens. Payment records may be retained by Razorpay and by us where the law requires it.',
      ),
      LegalSection(
        'Security',
        'Data is encrypted in transit, and every user can only access their own records. No system is perfectly secure, so please keep your password private.',
      ),
      LegalSection(
        'Your rights',
        'You can ask to access or correct your data by emailing $kSupportEmail. We handle personal data in accordance with applicable Indian law.',
      ),
      LegalSection(
        'Children',
        'The app is intended for adults. If you are under 18, use it only with a parent or guardian\'s permission.',
      ),
      LegalSection(
        'Changes',
        'If we change this policy we will update the date above and, for important changes, tell you in the app.',
      ),
    ],
  ),
  LegalDoc(
    'terms',
    'Terms & Conditions',
    'By creating an account or booking through BookMyGroom you agree to these terms. If you do not agree, please do not use the app.',
    [
      LegalSection(
        'Who we are',
        'BookMyGroom is operated by $kBusinessName. The app lets you book salon and grooming services and pay for them online or at the studio.',
      ),
      LegalSection(
        'Your account',
        'You must give accurate details and keep your password safe. You are responsible for activity on your account. You can delete your account at any time from the Profile screen.',
      ),
      LegalSection(
        'Bookings',
        'A booking is confirmed once you see the confirmation screen. For online payments, the slot is held for 10 minutes while you pay and is released if payment is not completed. If you choose "Any available stylist", we assign one for you. Please arrive on time. We may need to reschedule if a stylist becomes unavailable, and we will tell you as early as we can.',
      ),
      LegalSection(
        'Prices and payments',
        'Prices are in Indian rupees and include a breakdown of GST at checkout. The final amount is calculated by our server and confirmed when you book. Online payments are processed by Razorpay. Pay-at-salon bookings are paid at the studio after your service.',
      ),
      LegalSection(
        'Coupons and loyalty points',
        'Coupons apply only to the services and conditions stated, have maximum discounts, and may expire or be withdrawn. Loyalty points are earned on completed visits, have no cash value, are not transferable, and the programme may change. Points are not given for cancelled or missed bookings.',
      ),
      LegalSection(
        'Cancellations and refunds',
        'Our Cancellation & Refund Policy forms part of these terms.',
      ),
      LegalSection(
        'Check-in and conduct',
        'Show your QR pass at reception. Passes are single use and valid only around your appointment time. Please treat staff and other guests respectfully. We may refuse service for abusive behaviour.',
      ),
      LegalSection(
        'Reviews',
        'Only guests with a completed visit can review. Reviews must be honest, lawful and free of abuse or private information. We may remove reviews that break these rules.',
      ),
      LegalSection(
        'Using the app',
        'Do not misuse the app, attempt to access other people\'s data, interfere with its security, or use it for anything unlawful. QR passes and accounts must not be shared or sold.',
      ),
      LegalSection(
        'Service and liability',
        'We work to keep the app available and accurate, but it is provided "as is" and may occasionally be unavailable. Beauty and grooming services carry individual risks such as allergic reactions; please tell your stylist about allergies and skin conditions. To the extent permitted by law, we are not liable for indirect or consequential losses, and our total liability for any booking is limited to the amount you paid for it.',
      ),
      LegalSection(
        'Changes and ending use',
        'We may update these terms or the app. Continuing to use the app after a change means you accept it. We may suspend accounts that break these terms.',
      ),
      LegalSection(
        'Governing law',
        'These terms are governed by the laws of India. Courts at $kJurisdiction have jurisdiction, subject to any rights you have under consumer protection law.',
      ),
      LegalSection('Contact', 'Questions about these terms: $kSupportEmail.'),
    ],
  ),
  LegalDoc(
    'cancellation',
    'Cancellation & Refund Policy',
    'How cancellations and refunds work for bookings made in BookMyGroom.',
    [
      LegalSection(
        'Cancelling a booking',
        'You can cancel for free from the appointment pass up to 4 hours before the start time. Within 4 hours of the start time the app will not let you cancel; please contact the studio or us.',
      ),
      LegalSection(
        'Refunds for online payments',
        'If you cancel a paid booking in time, the amount you paid is refunded to the original payment method. Refunds are started by us after the cancellation and usually reach your account within 5 to 7 working days, depending on your bank or payment provider.',
      ),
      LegalSection(
        'Pay-at-salon bookings',
        'Nothing is charged online, so there is nothing to refund. Please cancel if you cannot make it so the slot can be offered to someone else.',
      ),
      LegalSection(
        'Missed appointments',
        'If you do not arrive, the booking is treated as missed and online payments are not refunded.',
      ),
      LegalSection(
        'If we cancel or reschedule',
        'If the studio cancels or cannot serve you, you will receive a full refund of anything paid online, or we will help you rebook.',
      ),
      LegalSection(
        'Payment taken but no booking',
        'If money was deducted but you do not see a confirmed booking, wait a few minutes and check Bookings. If it still does not appear, email $kSupportEmail with your payment reference and we will confirm the booking or refund you.',
      ),
      LegalSection(
        'Coupons and points',
        'A coupon used on a cancelled booking is not reissued unless the cancellation was by us. Points are earned only on completed visits.',
      ),
    ],
  ),
  LegalDoc(
    'support',
    'Help & Support',
    'Need a hand? Email us and include your booking reference (it starts with BMG-) so we can find it quickly.',
    [
      LegalSection('Email', kSupportEmail),
      LegalSection(
        'Before you write',
        'Check Bookings for the live status of your appointment. For payment problems, include the date and amount. To delete your account, go to Profile, then Delete account.',
      ),
    ],
  ),
];

LegalDoc? legalBySlug(String slug) {
  for (final d in legalDocs) {
    if (d.slug == slug) return d;
  }
  return null;
}
