<%--
  Created by IntelliJ IDEA.
  User: Youcode
  Date: 21/10/2025
  Time: 13:43
  To change this template use File | Settings | File Templates.
--%><%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Confirmation - MediBook</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Inter', sans-serif;
        }

        @keyframes checkmark {
            0% {
                stroke-dashoffset: 100;
            }
            100% {
                stroke-dashoffset: 0;
            }
        }

        @keyframes scaleIn {
            0% {
                transform: scale(0);
                opacity: 0;
            }
            50% {
                transform: scale(1.1);
            }
            100% {
                transform: scale(1);
                opacity: 1;
            }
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

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
        }

        @keyframes confetti {
            0% {
                transform: translateY(0) rotate(0deg);
                opacity: 1;
            }
            100% {
                transform: translateY(100vh) rotate(720deg);
                opacity: 0;
            }
        }

        .checkmark-circle {
            stroke-dasharray: 166;
            stroke-dashoffset: 166;
            animation: checkmark 0.6s cubic-bezier(0.65, 0, 0.45, 1) 0.3s forwards;
        }

        .checkmark {
            stroke-dasharray: 48;
            stroke-dashoffset: 48;
            animation: checkmark 0.3s cubic-bezier(0.65, 0, 0.45, 1) 0.8s forwards;
        }

        .success-icon {
            animation: scaleIn 0.5s cubic-bezier(0.68, -0.55, 0.265, 1.55) forwards;
        }

        .fade-in-up {
            animation: fadeInUp 0.8s ease-out forwards;
            opacity: 0;
        }

        .glassmorphism {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .gradient-bg {
            background: linear-gradient(135deg, #fef5ff 0%, #f0f9ff 25%, #faf5ff 50%, #f0fdf4 75%, #fef5ff 100%);
        }

        .btn-premium {
            background: linear-gradient(135deg, #8b5cf6 0%, #ec4899 100%);
            transition: all 0.3s ease;
        }

        .btn-premium:hover {
            transform: scale(1.05);
            box-shadow: 0 20px 40px rgba(139, 92, 246, 0.3);
        }

        .btn-outline {
            border: 2px solid #8b5cf6;
            transition: all 0.3s ease;
        }

        .btn-outline:hover {
            background: linear-gradient(135deg, #8b5cf6 0%, #ec4899 100%);
            color: white;
            transform: translateY(-2px);
        }

        .decoration-blob {
            position: absolute;
            border-radius: 50%;
            filter: blur(60px);
            opacity: 0.3;
            z-index: 0;
        }

        .confetti {
            position: absolute;
            width: 10px;
            height: 10px;
            animation: confetti 3s ease-out forwards;
        }

        .float-animation {
            animation: float 6s ease-in-out infinite;
        }
    </style>
</head>
<body class="gradient-bg min-h-screen flex items-center justify-center p-4">

<!-- Decorative Blobs -->
<div class="decoration-blob w-96 h-96 bg-purple-300 absolute top-0 -left-48"></div>
<div class="decoration-blob w-96 h-96 bg-pink-300 absolute bottom-0 -right-48"></div>
<div class="decoration-blob w-96 h-96 bg-green-300 absolute top-1/2 left-1/2 transform -translate-x-1/2 -translate-y-1/2"></div>

<!-- Confetti Container -->
<div id="confettiContainer" class="fixed inset-0 pointer-events-none z-50"></div>

<!-- Main Content -->
<div class="relative z-10 w-full max-w-2xl">
    <div class="glassmorphism rounded-3xl shadow-2xl overflow-hidden">
        <div class="p-8 md:p-12 text-center">

            <!-- Success Icon -->
            <div class="mb-8 flex justify-center">
                <div class="success-icon relative">
                    <svg class="w-32 h-32" viewBox="0 0 52 52">
                        <circle class="checkmark-circle" cx="26" cy="26" r="25" fill="none" stroke="#10b981" stroke-width="2"/>
                        <path class="checkmark" fill="none" stroke="#10b981" stroke-width="3" d="M14.1 27.2l7.1 7.2 16.7-16.8"/>
                    </svg>

                    <!-- Floating hearts -->
                    <div class="absolute -top-4 -right-4 text-4xl float-animation">💚</div>
                    <div class="absolute -bottom-4 -left-4 text-3xl float-animation" style="animation-delay: 0.5s;">✨</div>
                </div>
            </div>

            <!-- Title -->
            <h1 class="text-4xl md:text-5xl font-light text-gray-900 mb-4 fade-in-up" style="animation-delay: 0.2s;">
                Rendez-vous confirmé !
            </h1>

            <p class="text-xl text-gray-600 font-light mb-8 fade-in-up" style="animation-delay: 0.3s;">
                Votre rendez-vous a été pris avec succès
            </p>

            <!-- Appointment Details Card -->
            <div class="glassmorphism rounded-2xl p-6 mb-8 text-left fade-in-up" style="animation-delay: 0.4s;">
                <h2 class="text-lg font-semibold text-gray-900 mb-4 flex items-center gap-2">
                    <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                    </svg>
                    Détails du rendez-vous
                </h2>

                <div class="space-y-4">
                    <!-- Doctor -->
                    <div class="flex items-start gap-3">
                        <div class="w-12 h-12 bg-gradient-to-br from-purple-400 to-pink-500 rounded-xl flex items-center justify-center flex-shrink-0">
                            <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                            </svg>
                        </div>
                        <div class="flex-1">
                            <p class="text-sm text-gray-500 font-light">Médecin</p>
                            <p class="text-gray-900 font-medium">Dr. ${appointment.getDoctor().prenom} ${appointment.getDoctor().nom}</p>
                            <p class="text-sm text-purple-600 font-light">${appointment.getDoctor().getSpecialite().nom}</p>
                        </div>
                    </div>

                    <!-- Date & Time -->
                    <div class="flex items-start gap-3">
                        <div class="w-12 h-12 bg-gradient-to-br from-blue-400 to-cyan-500 rounded-xl flex items-center justify-center flex-shrink-0">
                            <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                            </svg>
                        </div>
                    </div>

                    <!-- Location -->
                    <div class="flex items-start gap-3">
                        <div class="w-12 h-12 bg-gradient-to-br from-green-400 to-emerald-500 rounded-xl flex items-center justify-center flex-shrink-0">
                            <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                            </svg>
                        </div>
                        <div class="flex-1">
                            <p class="text-sm text-gray-500 font-light">Lieu</p>
                            <p class="text-gray-900 font-medium">Cabinet médical</p>
                            <p class="text-sm text-green-600 font-light">Paris 8ème</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Info Box -->
            <div class="bg-blue-50 border border-blue-200 rounded-2xl p-4 mb-8 fade-in-up" style="animation-delay: 0.5s;">
                <div class="flex items-start gap-3">
                    <svg class="w-6 h-6 text-blue-600 flex-shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                    </svg>
                    <div class="text-left">
                        <p class="text-sm text-blue-900 font-medium mb-1">Confirmation envoyée</p>
                        <p class="text-sm text-blue-700 font-light">Un email de confirmation a été envoyé à votre adresse. Pensez à arriver 10 minutes avant votre rendez-vous.</p>
                    </div>
                </div>
            </div>

            <!-- Action Buttons -->
            <div class="flex flex-col sm:flex-row gap-4 fade-in-up" style="animation-delay: 0.6s;">
                <a href="/patient/dashboard" class="flex-1 btn-premium text-white py-4 rounded-2xl font-medium text-center shadow-lg flex items-center justify-center gap-2">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"/>
                    </svg>
                    Tableau de bord
                </a>
                <a href="/patient/doctors" class="flex-1 btn-outline text-purple-600 py-4 rounded-2xl font-medium text-center flex items-center justify-center gap-2">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                    </svg>
                    Autres médecins
                </a>
            </div>

            <!-- Additional Actions -->
            <div class="mt-6 flex flex-col sm:flex-row items-center justify-center gap-4 fade-in-up" style="animation-delay: 0.7s;">
                <button onclick="window.print()" class="text-gray-600 hover:text-purple-600 transition text-sm font-light flex items-center gap-2">
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z"/>
                    </svg>
                    Imprimer
                </button>
                <span class="text-gray-300">•</span>
                <button onclick="downloadICS()" class="text-gray-600 hover:text-purple-600 transition text-sm font-light flex items-center gap-2">
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                    </svg>
                    Ajouter au calendrier
                </button>
            </div>
        </div>
    </div>

    <!-- Quick Tips -->
    <div class="mt-8 glassmorphism rounded-2xl p-6 fade-in-up" style="animation-delay: 0.8s;">
        <h3 class="text-lg font-semibold text-gray-900 mb-4 flex items-center gap-2">
            <span>💡</span>
            Conseils avant votre rendez-vous
        </h3>
        <ul class="space-y-3 text-sm text-gray-600 font-light">
            <li class="flex items-start gap-2">
                <span class="text-green-500 mt-0.5">✓</span>
                <span>Préparez votre carte vitale et votre carte mutuelle</span>
            </li>
            <li class="flex items-start gap-2">
                <span class="text-green-500 mt-0.5">✓</span>
                <span>Apportez vos anciens examens médicaux si nécessaire</span>
            </li>
            <li class="flex items-start gap-2">
                <span class="text-green-500 mt-0.5">✓</span>
                <span>Notez vos questions et symptômes à discuter avec le médecin</span>
            </li>
        </ul>
    </div>
</div>

<!-- JavaScript -->
<script>
    // Create confetti effect
    function createConfetti() {
        const container = document.getElementById('confettiContainer');
        const colors = ['#8b5cf6', '#ec4899', '#10b981', '#3b82f6', '#f59e0b'];

        for (let i = 0; i < 50; i++) {
            setTimeout(() => {
                const confetti = document.createElement('div');
                confetti.className = 'confetti';
                confetti.style.left = Math.random() * 100 + '%';
                confetti.style.backgroundColor = colors[Math.floor(Math.random() * colors.length)];
                confetti.style.animationDelay = Math.random() * 0.5 + 's';
                confetti.style.animationDuration = (Math.random() * 2 + 2) + 's';
                container.appendChild(confetti);

                setTimeout(() => confetti.remove(), 3000);
            }, i * 30);
        }
    }

    // Download calendar event
    function downloadICS() {
        const event = {
            title: 'Rendez-vous médical - Dr. ${appointment.doctor.prenom} ${appointment.doctor.nom}',
            start: '${appointment.dateTime}',
            duration: 30, // minutes
            location: 'Cabinet médical, Paris 8ème',
            description: 'Rendez-vous avec Dr. ${appointment.doctor.prenom} ${appointment.doctor.nom} - ${appointment.doctor.specialite.nom}'
        };

        // ICS file generation would go here
        alert('Fonction d\'ajout au calendrier à implémenter');
    }

    // Trigger confetti on load
    window.addEventListener('load', () => {
        setTimeout(createConfetti, 500);
    });
</script>

</body>
</html>
