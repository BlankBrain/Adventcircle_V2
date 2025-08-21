/// Service Categories for Marketplace
/// Professional services offered by SDA community members
enum ServiceCategory {
  // Professional Services
  plumber,
  electrician,
  carpenter,
  painter,
  landscaper,
  cleaner,
  handyman,
  
  // Medical & Health
  doctor,
  nurse,
  dentist,
  therapist,
  nutritionist,
  
  // Legal & Financial
  lawyer,
  accountant,
  financialAdvisor,
  realEstate,
  
  // Education & Training
  tutor,
  musicTeacher,
  languageTeacher,
  coach,
  
  // Technology
  webDeveloper,
  graphicDesigner,
  photographer,
  videographer,
  itSupport,
  
  // Transportation
  driver,
  delivery,
  moving,
  
  // Other
  babysitter,
  petCare,
  eventPlanning,
  catering,
  other,
}

extension ServiceCategoryExtension on ServiceCategory {
  String get displayName {
    switch (this) {
      case ServiceCategory.plumber:
        return 'Plumber';
      case ServiceCategory.electrician:
        return 'Electrician';
      case ServiceCategory.carpenter:
        return 'Carpenter';
      case ServiceCategory.painter:
        return 'Painter';
      case ServiceCategory.landscaper:
        return 'Landscaper';
      case ServiceCategory.cleaner:
        return 'Cleaner';
      case ServiceCategory.handyman:
        return 'Handyman';
      case ServiceCategory.doctor:
        return 'Doctor';
      case ServiceCategory.nurse:
        return 'Nurse';
      case ServiceCategory.dentist:
        return 'Dentist';
      case ServiceCategory.therapist:
        return 'Therapist';
      case ServiceCategory.nutritionist:
        return 'Nutritionist';
      case ServiceCategory.lawyer:
        return 'Lawyer';
      case ServiceCategory.accountant:
        return 'Accountant';
      case ServiceCategory.financialAdvisor:
        return 'Financial Advisor';
      case ServiceCategory.realEstate:
        return 'Real Estate';
      case ServiceCategory.tutor:
        return 'Tutor';
      case ServiceCategory.musicTeacher:
        return 'Music Teacher';
      case ServiceCategory.languageTeacher:
        return 'Language Teacher';
      case ServiceCategory.coach:
        return 'Coach';
      case ServiceCategory.webDeveloper:
        return 'Web Developer';
      case ServiceCategory.graphicDesigner:
        return 'Graphic Designer';
      case ServiceCategory.photographer:
        return 'Photographer';
      case ServiceCategory.videographer:
        return 'Videographer';
      case ServiceCategory.itSupport:
        return 'IT Support';
      case ServiceCategory.driver:
        return 'Driver';
      case ServiceCategory.delivery:
        return 'Delivery';
      case ServiceCategory.moving:
        return 'Moving Services';
      case ServiceCategory.babysitter:
        return 'Babysitter';
      case ServiceCategory.petCare:
        return 'Pet Care';
      case ServiceCategory.eventPlanning:
        return 'Event Planning';
      case ServiceCategory.catering:
        return 'Catering';
      case ServiceCategory.other:
        return 'Other';
    }
  }
  
  String get icon {
    // TODO: Return appropriate icon name or path
    return 'service_icon';
  }
}