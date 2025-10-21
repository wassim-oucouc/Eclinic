<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Profil du Médecin - MediBook</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
  <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
  <script src="https://cdn.jsdelivr.net/npm/flatpickr/dist/l10n/fr.js"></script>
  <style>
    * {
      font-family: 'Inter', sans-serif;
    }

    @keyframes fadeInUp {
      from {
        opacity: 0;
        transform: translateY(30px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    .fade-in-up {
      animation: fadeInUp 0.8s ease-out forwards;
      opacity: 0;
    }

    .profile-section {
      animation: fadeInUp 0.6s ease-out forwards;
      opacity: 0;
    }

    .booking-section {
      animation: fadeInUp 0.8s ease-out forwards;
      animation-delay: 0.3s;
      opacity: 0;
    }

    .glassmorphism {
      background: rgba(255, 255, 255, 0.7);
      backdrop-filter: blur(20px);
      -webkit-backdrop-filter: blur(20px);
      border: 1px solid rgba(255, 255, 255, 0.3);
    }

    .gradient-bg {
      background: linear-gradient(135deg, #fef5ff 0%, #f0f9ff 25%, #faf5ff 50%, #f0fdf4 75%, #fef5ff 100%);
    }

    .gradient-header {
      background: linear-gradient(135deg, #a78bfa 0%, #ec4899 50%, #f59e0b 100%);
    }

    .gradient-text {
      background: linear-gradient(135deg, #8b5cf6 0%, #ec4899 50%, #f59e0b 100%);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    .hover-lift {
      transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
    }

    .hover-lift:hover {
      transform: translateY(-8px);
      box-shadow: 0 20px 60px rgba(139, 92, 246, 0.15);
    }

    .time-slot {
      transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    }

    .time-slot:hover {
      transform: translateY(-3px);
      box-shadow: 0 8px 20px rgba(139, 92, 246, 0.2);
    }

    .time-slot.selected {
      background: linear-gradient(135deg, #8b5cf6 0%, #ec4899 100%);
      color: white;
      transform: scale(1.05);
      box-shadow: 0 8px 25px rgba(139, 92, 246, 0.4);
    }

    .btn-premium {
      background: linear-gradient(135deg, #8b5cf6 0%, #ec4899 100%);
      transition: all 0.3s ease;
    }

    .btn-premium:hover:not(:disabled) {
      transform: scale(1.02);
      box-shadow: 0 20px 40px rgba(139, 92, 246, 0.3);
    }

    .decoration-blob {
      position: absolute;
      border-radius: 50%;
      filter: blur(80px);
      opacity: 0.2;
      z-index: 0;
    }
  </style>
</head>
<body class="gradient-bg min-h-screen">

<div class="decoration-blob w-96 h-96 bg-purple-300 absolute top-0 -right-48"></div>
<div class="decoration-blob w-96 h-96 bg-pink-300 absolute top-96 -left-48"></div>

<!-- Header -->
<header class="glassmorphism sticky top-0 z-50 border-b border-white/20">
  <div class="max-w-7xl mx-auto px-6 lg:px-8">
    <div class="flex items-center justify-between h-20">
      <div class="flex items-center gap-3 fade-in-up">
        <div class="w-11 h-11 bg-gradient-to-br from-purple-500 to-pink-500 rounded-2xl flex items-center justify-center shadow-lg">
          <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"/>
          </svg>
        </div>
        <div>
          <h1 class="text-xl font-semibold text-gray-800">MediBook</h1>
          <p class="text-xs text-gray-500 font-light">Santé & Bien-être</p>
        </div>
      </div>
    </div>
  </div>
</header>

<!-- Main Content -->
<div class="max-w-7xl mx-auto px-6 lg:px-8 py-16">
  <div class="profile-section glassmorphism rounded-3xl shadow-2xl overflow-hidden">

    <!-- Profile Header -->
    <div class="relative h-72 gradient-header overflow-hidden">
      <div class="relative h-full flex items-end p-10">
        <div class="flex flex-col md:flex-row items-center md:items-end gap-6 w-full">
          <div class="w-36 h-36 rounded-3xl border-4 border-white shadow-2xl overflow-hidden">
            <img src="https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=150&h=150&fit=crop&crop=face"
                 alt="Dr. ${doctor.prenom} ${doctor.nom}"
                 class="w-full h-full object-cover">
          </div>
          <div class="text-white text-center md:text-left flex-1">
            <h1 class="text-4xl font-light mb-2">Dr. ${doctor.prenom} ${doctor.nom}</h1>
            <p class="text-xl font-light mb-4 opacity-90">${doctor.getSpecialite().nom}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Profile Content -->
    <div class="p-10">
      <div class="grid lg:grid-cols-3 gap-10">

        <!-- Left Column -->
        <div class="lg:col-span-2 space-y-8">
          <div>
            <h2 class="text-3xl font-light text-gray-900 mb-6">
              À propos du
              <span class="gradient-text font-medium">Dr. ${doctor.prenom} ${doctor.nom}</span>
            </h2>
            <p class="text-gray-600 font-light leading-relaxed text-lg">
              Le Dr. ${doctor.prenom} ${doctor.nom} est un ${doctor.getSpecialite().nom} expérimenté avec plus de 15 ans de pratique médicale.
            </p>
          </div>

          <div class="grid md:grid-cols-2 gap-6">
            <div class="glassmorphism rounded-3xl p-6 hover-lift">
              <div class="flex items-center gap-4">
                <div class="w-14 h-14 bg-gradient-to-br from-purple-100 to-pink-100 rounded-2xl flex items-center justify-center">
                  <svg class="w-7 h-7 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/>
                  </svg>
                </div>
                <div>
                  <h3 class="font-medium text-gray-900 text-lg">Expérience</h3>
                  <p class="text-gray-600 font-light">15 ans de pratique</p>
                </div>
              </div>
            </div>

            <div class="glassmorphism rounded-3xl p-6 hover-lift">
              <div class="flex items-center gap-4">
                <div class="w-14 h-14 bg-gradient-to-br from-blue-100 to-purple-100 rounded-2xl flex items-center justify-center">
                  <svg class="w-7 h-7 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                  </svg>
                </div>
                <div>
                  <h3 class="font-medium text-gray-900 text-lg">Localisation</h3>
                  <p class="text-gray-600 font-light">Paris 8ème</p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Right Column - Booking Form -->
        <div class="booking-section">
          <div class="glassmorphism rounded-3xl p-8 sticky top-24">
            <div class="text-center mb-8">
              <h3 class="text-2xl font-light text-gray-900 mb-2">Prendre rendez-vous</h3>
              <p class="text-gray-600 font-light text-sm">Choisissez votre créneau idéal</p>
            </div>

            <!-- Formulaire de réservation -->
            <form method="post" action="${pageContext.request.contextPath}/patient/doctor?action=confirmation" id="bookingForm">

              <!-- Hidden input pour l'heure sélectionnée -->
              <input type="hidden" name="timeSelected" id="selectedTime">

              <!-- Date Picker -->
              <div class="mb-6">
                <label class="block text-sm font-medium text-gray-700 mb-3">Date souhaitée</label>
                <div class="relative">
                  <svg class="absolute left-4 top-1/2 transform -translate-y-1/2 w-5 h-5 text-gray-400 pointer-events-none z-10" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                  </svg>
                  <input
                          type="text"
                          name="datePicker"
                          id="datePicker"
                          placeholder="Sélectionnez une date"
                          class="w-full pl-12 pr-4 py-4 border border-gray-200 rounded-2xl text-gray-700 font-light cursor-pointer focus:outline-none focus:ring-2 focus:ring-purple-400"
                          required
                  >
                </div>
              </div>

              <!-- Time Slots -->
              <div id="timeSlots" class="mb-6 hidden">
                <label class="block text-sm font-medium text-gray-700 mb-3">Créneaux disponibles</label>
                <div class="grid grid-cols-2 gap-3">
                  <button type="button" class="time-slot px-4 py-3 glassmorphism rounded-2xl text-sm font-medium text-gray-700" data-time="09:00">
                    09:00
                  </button>
                  <button type="button" class="time-slot px-4 py-3 glassmorphism rounded-2xl text-sm font-medium text-gray-700" data-time="09:30">
                    09:30
                  </button>
                  <button type="button" class="time-slot px-4 py-3 glassmorphism rounded-2xl text-sm font-medium text-gray-700" data-time="10:00">
                    10:00
                  </button>
                  <button type="button" class="time-slot px-4 py-3 glassmorphism rounded-2xl text-sm font-medium text-gray-700" data-time="10:30">
                    10:30
                  </button>
                  <button type="button" class="time-slot px-4 py-3 glassmorphism rounded-2xl text-sm font-medium text-gray-700" data-time="11:00">
                    11:00
                  </button>
                  <button type="button" class="time-slot px-4 py-3 glassmorphism rounded-2xl text-sm font-medium text-gray-700" data-time="11:30">
                    11:30
                  </button>
                </div>
              </div>

              <!-- Submit Button -->
              <button
                      type="submit"
                      id="bookAppointment"
                      class="w-full btn-premium text-white py-4 rounded-2xl font-medium shadow-lg disabled:opacity-50 disabled:cursor-not-allowed"
                      disabled
              >
                Confirmer le rendez-vous
              </button>

            </form>

            <p class="text-xs text-gray-500 font-light mt-4 text-center">
              ✉️ Confirmation envoyée par email
            </p>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- JavaScript -->
<script>
  document.addEventListener("DOMContentLoaded", function() {

    // Initialisation du calendrier Flatpickr
    flatpickr("#datePicker", {
      locale: "fr",
      dateFormat: "d/m/Y",
      minDate: "today",
      disableMobile: true,
      onChange: function(selectedDates, dateStr, instance) {
        // Afficher les créneaux horaires quand une date est sélectionnée
        const timeSlots = document.getElementById('timeSlots');
        timeSlots.classList.remove('hidden');
        timeSlots.style.opacity = '0';
        setTimeout(() => {
          timeSlots.style.transition = 'opacity 0.5s ease';
          timeSlots.style.opacity = '1';
        }, 10);
      }
    });

    // Gestion de la sélection d'un créneau horaire
    const timeButtons = document.querySelectorAll(".time-slot");
    const hiddenInput = document.getElementById("selectedTime");
    const confirmBtn = document.getElementById("bookAppointment");

    timeButtons.forEach(btn => {
      btn.addEventListener("click", function(e) {
        e.preventDefault(); // Empêcher le comportement par défaut

        // Retirer la classe 'selected' de tous les boutons
        timeButtons.forEach(b => b.classList.remove("selected"));

        // Ajouter la classe 'selected' au bouton cliqué
        this.classList.add("selected");

        // Récupérer la valeur de l'attribut data-time et la mettre dans l'input caché
        const timeValue = this.getAttribute("data-time");
        hiddenInput.value = timeValue;

        // Log pour vérifier (vous pouvez le retirer en production)
        console.log("Heure sélectionnée:", timeValue);

        // Activer le bouton de confirmation
        confirmBtn.disabled = false;
      });
    });

    // Optionnel: Validation du formulaire avant soumission
    document.getElementById("bookingForm").addEventListener("submit", function(e) {
      const dateValue = document.getElementById("datePicker").value;
      const timeValue = document.getElementById("selectedTime").value;

      if (!dateValue || !timeValue) {
        e.preventDefault();
        alert("Veuillez sélectionner une date et un créneau horaire.");
        return false;
      }

      console.log("Formulaire soumis avec:", {date: dateValue, time: timeValue});
    });

  });
</script>

</body>
</html>