<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MediBook - Votre santé, notre priorité</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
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

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
        }

        @keyframes pulse-slow {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }

        .fade-in-up {
            animation: fadeInUp 0.8s ease-out forwards;
            opacity: 0;
        }

        .doctor-card {
            animation: fadeInUp 0.6s ease-out forwards;
            opacity: 0;
        }

        .doctor-card:nth-child(1) { animation-delay: 0.1s; }
        .doctor-card:nth-child(2) { animation-delay: 0.2s; }
        .doctor-card:nth-child(3) { animation-delay: 0.3s; }
        .doctor-card:nth-child(4) { animation-delay: 0.4s; }
        .doctor-card:nth-child(5) { animation-delay: 0.5s; }
        .doctor-card:nth-child(6) { animation-delay: 0.6s; }

        .float-animation {
            animation: float 6s ease-in-out infinite;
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

        .search-glow:focus {
            box-shadow: 0 0 0 4px rgba(139, 92, 246, 0.1);
        }

        .btn-premium {
            background: linear-gradient(135deg, #8b5cf6 0%, #ec4899 100%);
            transition: all 0.3s ease;
        }

        .btn-premium:hover {
            transform: scale(1.05);
            box-shadow: 0 20px 40px rgba(139, 92, 246, 0.3);
        }

        .decoration-blob {
            position: absolute;
            border-radius: 50%;
            filter: blur(60px);
            opacity: 0.3;
            z-index: 0;
        }

        .pulse-dot {
            animation: pulse-slow 2s cubic-bezier(0.4, 0, 0.6, 1) infinite;
        }
    </style>
</head>
<body class="gradient-bg min-h-screen">

<!-- Decorative Blobs -->
<div class="decoration-blob w-96 h-96 bg-purple-300 absolute top-20 -left-48"></div>
<div class="decoration-blob w-96 h-96 bg-pink-300 absolute top-96 right-0"></div>
<div class="decoration-blob w-96 h-96 bg-blue-300 absolute bottom-0 left-1/3"></div>

<!-- Header Premium -->
<header class="glassmorphism sticky top-0 z-50 border-b border-white/20">
    <div class="max-w-7xl mx-auto px-6 lg:px-8">
        <div class="flex items-center justify-between h-20">
            <!-- Logo -->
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

            <!-- Navigation -->
            <nav class="hidden md:flex items-center gap-8 fade-in-up" style="animation-delay: 0.1s;">
                <a href="#" class="text-purple-600 font-medium text-sm">Médecins</a>
                <a href="#" class="text-gray-600 hover:text-gray-900 transition text-sm font-light">Rendez-vous</a>
                <a href="#" class="text-gray-600 hover:text-gray-900 transition text-sm font-light">Contact</a>
            </nav>

            <!-- User Actions -->
            <div class="flex items-center gap-3 fade-in-up" style="animation-delay: 0.2s;">
                <button class="p-2.5 hover:bg-white/50 rounded-xl transition-all">
                    <svg class="w-5 h-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11a6.002 6.002 0 00-4-5.659V5a2 2 0 10-4 0v.341C7.67 6.165 6 8.388 6 11v3.159c0 .538-.214 1.055-.595 1.436L4 17h5m6 0v1a3 3 0 11-6 0v-1m6 0H9"/>
                    </svg>
                </button>
                <div class="w-10 h-10 bg-gradient-to-br from-purple-400 to-pink-500 rounded-2xl flex items-center justify-center cursor-pointer shadow-lg">
                    <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                    </svg>
                </div>
            </div>
        </div>
    </div>
</header>

<!-- Hero Section -->
<div class="relative overflow-hidden py-24">
    <div class="max-w-7xl mx-auto px-6 lg:px-8">
        <div class="text-center mb-16">
            <div class="inline-flex items-center gap-2 glassmorphism px-4 py-2 rounded-full mb-6 fade-in-up">
                <span class="w-2 h-2 bg-green-400 rounded-full pulse-dot"></span>
                <span class="text-sm text-gray-700 font-light">Plus de 1000+ médecins disponibles</span>
            </div>

            <h2 class="text-5xl md:text-7xl font-light text-gray-900 mb-6 fade-in-up" style="animation-delay: 0.1s;">
                Trouvez votre
                <span class="gradient-text font-semibold block mt-2">médecin idéal</span>
            </h2>

            <p class="text-xl text-gray-600 font-light max-w-2xl mx-auto fade-in-up" style="animation-delay: 0.2s;">
                Des professionnels de santé qualifiés, disponibles pour vous accompagner
            </p>
        </div>

        <!-- Search Bar Premium -->
        <div class="max-w-4xl mx-auto fade-in-up" style="animation-delay: 0.3s;">
            <div class="glassmorphism rounded-3xl shadow-2xl p-3">
                <div class="flex flex-col md:flex-row gap-3">
                    <!-- Search Input -->
                    <div class="flex-1 relative">
                        <svg class="absolute left-5 top-1/2 transform -translate-y-1/2 w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                        </svg>
                        <input
                                type="text"
                                id="searchInput"
                                placeholder="Rechercher un médecin..."
                                class="w-full pl-14 pr-6 py-4 bg-white rounded-2xl border-0 focus:outline-none search-glow text-gray-700 font-light"
                        >
                    </div>

                    <!-- Specialty Filter -->
                    <div class="relative md:w-72">
                        <svg class="absolute left-5 top-1/2 transform -translate-y-1/2 w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10"/>
                        </svg>
                        <select
                                id="specialtyFilter"
                                class="w-full pl-14 pr-6 py-4 bg-white rounded-2xl border-0 focus:outline-none appearance-none cursor-pointer search-glow text-gray-700 font-light"
                        >
                            <option value="">Toutes spécialités</option>
                            <option value="Cardiologue">Cardiologue</option>
                            <option value="Dermatologue">Dermatologue</option>
                            <option value="Pédiatre">Pédiatre</option>
                            <option value="Orthopédiste">Orthopédiste</option>
                            <option value="Généraliste">Généraliste</option>
                        </select>
                    </div>

                    <!-- Search Button -->
                    <button class="btn-premium text-white px-10 py-4 rounded-2xl font-medium flex items-center justify-center gap-2 shadow-lg">
                        <span>Rechercher</span>
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7l5 5m0 0l-5 5m5-5H6"/>
                        </svg>
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Quick Filters -->
<div class="max-w-7xl mx-auto px-6 lg:px-8 mb-16">
    <div class="glassmorphism rounded-3xl p-6 shadow-lg fade-in-up">
        <div class="flex flex-wrap gap-3 justify-center">
            <button class="filter-btn px-6 py-3 rounded-full bg-gradient-to-r from-purple-500 to-pink-500 text-white font-medium shadow-lg hover:shadow-xl transition-all" data-specialty="">
                Tous
            </button>
            <button class="filter-btn px-6 py-3 rounded-full bg-white text-gray-700 font-light hover:bg-gradient-to-r hover:from-purple-50 hover:to-pink-50 transition-all" data-specialty="Cardiologue">
                ❤️ Cardiologue
            </button>
            <button class="filter-btn px-6 py-3 rounded-full bg-white text-gray-700 font-light hover:bg-gradient-to-r hover:from-purple-50 hover:to-pink-50 transition-all" data-specialty="Dermatologue">
                ✨ Dermatologue
            </button>
            <button class="filter-btn px-6 py-3 rounded-full bg-white text-gray-700 font-light hover:bg-gradient-to-r hover:from-purple-50 hover:to-pink-50 transition-all" data-specialty="Pédiatre">
                👶 Pédiatre
            </button>
            <button class="filter-btn px-6 py-3 rounded-full bg-white text-gray-700 font-light hover:bg-gradient-to-r hover:from-purple-50 hover:to-pink-50 transition-all" data-specialty="Orthopédiste">
                🦴 Orthopédiste
            </button>
        </div>
    </div>
</div>

<!-- Stats Section -->
<div class="max-w-7xl mx-auto px-6 lg:px-8 mb-16">
    <div class="grid grid-cols-2 md:grid-cols-4 gap-6">
        <div class="glassmorphism rounded-3xl p-8 text-center hover-lift">
            <div class="text-4xl font-light text-purple-600 mb-2" id="doctorCount">12</div>
            <div class="text-sm text-gray-600 font-light">Médecins trouvés</div>
        </div>
        <div class="glassmorphism rounded-3xl p-8 text-center hover-lift">
            <div class="text-4xl font-light text-pink-600 mb-2">98%</div>
            <div class="text-sm text-gray-600 font-light">Satisfaction</div>
        </div>
        <div class="glassmorphism rounded-3xl p-8 text-center hover-lift">
            <div class="text-4xl font-light text-blue-600 mb-2">24/7</div>
            <div class="text-sm text-gray-600 font-light">Disponibilité</div>
        </div>
        <div class="glassmorphism rounded-3xl p-8 text-center hover-lift">
            <div class="text-4xl font-light text-green-600 mb-2">1000+</div>
            <div class="text-sm text-gray-600 font-light">Rendez-vous/mois</div>
        </div>
    </div>
</div>

<!-- Doctors List -->
<div class="max-w-7xl mx-auto px-6 lg:px-8 pb-24">
    <!-- Section Header -->
    <div class="flex items-center justify-between mb-12">
        <div>
            <h3 class="text-3xl font-light text-gray-900 mb-2">Médecins disponibles</h3>
            <p class="text-gray-600 font-light">Sélectionnez un professionnel de santé</p>
        </div>
        <select class="px-5 py-3 glassmorphism rounded-2xl focus:outline-none text-sm font-light text-gray-700 cursor-pointer">
            <option>Plus pertinent</option>
            <option>Mieux notés</option>
            <option>Plus d'expérience</option>
            <option>Disponible aujourd'hui</option>
        </select>
    </div>

    <!-- Doctors Grid -->
    <div id="doctorsList" class="grid md:grid-cols-2 lg:grid-cols-3 gap-8">
        <c:forEach items="${docteurs}" var="doctor">
            <div class="doctor-card glassmorphism rounded-3xl overflow-hidden hover-lift group cursor-pointer" data-name="Dr. ${doctor.prenom} ${doctor.nom}" data-specialty="${doctor.getSpecialite().nom}">
                <!-- Doctor Image -->
                <div class="relative h-56 bg-gradient-to-br from-purple-400 via-pink-400 to-blue-400 overflow-hidden">
                    <img src="https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=400" alt="Dr. ${doctor.prenom} ${doctor.nom}" class="w-full h-full object-cover opacity-90 group-hover:scale-110 transition-transform duration-700">
                    <div class="absolute top-4 right-4">
                    <span class="glassmorphism text-green-700 text-xs font-medium px-3 py-1.5 rounded-full flex items-center gap-1.5">
                        <span class="w-1.5 h-1.5 bg-green-500 rounded-full pulse-dot"></span>
                        Disponible
                    </span>
                    </div>
                </div>

                <!-- Doctor Info -->
                <div class="p-6">
                    <h3 class="text-xl font-medium text-gray-900 mb-1">Dr. ${doctor.prenom} ${doctor.nom}</h3>
                    <p class="text-purple-600 font-light text-sm mb-4">${doctor.getSpecialite().nom}</p>

                    <!-- Rating -->
                    <div class="flex items-center gap-2 mb-5">
                        <div class="flex items-center gap-1 text-yellow-400">
                            <svg class="w-4 h-4 fill-current" viewBox="0 0 20 20">
                                <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"/>
                            </svg>
                            <svg class="w-4 h-4 fill-current" viewBox="0 0 20 20">
                                <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"/>
                            </svg>
                            <svg class="w-4 h-4 fill-current" viewBox="0 0 20 20">
                                <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"/>
                            </svg>
                            <svg class="w-4 h-4 fill-current" viewBox="0 0 20 20">
                                <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"/>
                            </svg>
                            <svg class="w-4 h-4 fill-current" viewBox="0 0 20 20">
                                <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"/>
                            </svg>
                        </div>
                        <span class="text-sm font-medium text-gray-900">4.9</span>
                        <span class="text-sm text-gray-500 font-light">(127 avis)</span>
                    </div>

                    <!-- Details -->
                    <div class="space-y-3 mb-6">
                        <div class="flex items-center gap-2 text-gray-600 text-sm font-light">
                            <svg class="w-4 h-4 text-purple-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/>
                            </svg>
                            <span>15 ans d'expérience</span>
                        </div>
                        <div class="flex items-center gap-2 text-gray-600 text-sm font-light">
                            <svg class="w-4 h-4 text-purple-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                            </svg>
                            <span>Paris 8ème</span>
                        </div>
                    </div>

                    <!-- Actions -->
                    <div class="flex gap-3">
                        <a href="/patient/doctor/profile?id=${doctor.id}" class="flex-1 btn-premium text-white py-3 rounded-2xl font-medium text-center text-sm shadow-lg">
                            Voir profil
                        </a>
                        <button class="p-3 glassmorphism rounded-2xl hover:bg-white/80 transition-all">
                            <svg class="w-5 h-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"/>
                            </svg>
                        </button>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <!-- No Results -->
    <div id="noResults" class="hidden text-center py-20">
        <div class="w-24 h-24 glassmorphism rounded-full flex items-center justify-center mx-auto mb-6">
            <svg class="w-12 h-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
            </svg>
        </div>
        <h3 class="text-2xl font-light text-gray-900 mb-2">Aucun médecin trouvé</h3>
        <p class="text-gray-600 font-light">Essayez de modifier vos critères de recherche</p>
    </div>
</div>

<!-- Footer Premium -->
<footer class="relative glassmorphism mt-24 border-t border-white/20">
    <div class="max-w-7xl mx-auto px-6 lg:px-8 py-16">
        <div class="grid md:grid-cols-4 gap-12 mb-12">
            <!-- Brand -->
            <div>
                <div class="flex items-center gap-2 mb-4">
                    <div class="w-10 h-10 bg-gradient-to-br from-purple-500 to-pink-500 rounded-2xl flex items-center justify-center shadow-lg">
                        <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"/>
                        </svg>
                    </div>
                    <span class="text-xl font-semibold text-gray-800">MediBook</span>
                </div>
                <p class="text-gray-600 text-sm font-light leading-relaxed">Votre plateforme de santé digitale pour une prise en charge personnalisée</p>
            </div>

            <!-- Quick Links -->
            <div>
                <h4 class="font-medium text-gray-900 mb-4">Navigation</h4>
                <ul class="space-y-3">
                    <li><a href="#" class="text-gray-600 hover:text-purple-600 transition text-sm font-light">Médecins</a></li>
                    <li><a href="#" class="text-gray-600 hover:text-purple-600 transition text-sm font-light">Spécialités</a></li>
                    <li><a href="#" class="text-gray-600 hover:text-purple-600 transition text-sm font-light">À propos</a></li>
                    <li><a href="#" class="text-gray-600 hover:text-purple-600 transition text-sm font-light">Contact</a></li>
                </ul>
            </div>

            <!-- Support -->
            <div>
                <h4 class="font-medium text-gray-900 mb-4">Support</h4>
                <ul class="space-y-3">
                    <li><a href="#" class="text-gray-600 hover:text-purple-600 transition text-sm font-light">Centre d'aide</a></li>
                    <li><a href="#" class="text-gray-600 hover:text-purple-600 transition text-sm font-light">FAQ</a></li>
                    <li><a href="#" class="text-gray-600 hover:text-purple-600 transition text-sm font-light">Conditions</a></li>
                    <li><a href="#" class="text-gray-600 hover:text-purple-600 transition text-sm font-light">Confidentialité</a></li>
                </ul>
            </div>

            <!-- Contact -->
            <div>
                <h4 class="font-medium text-gray-900 mb-4">Contact</h4>
                <ul class="space-y-3 text-sm font-light text-gray-600">
                    <li class="flex items-center gap-2">
                        <span>📧</span>
                        <span>contact@medibook.fr</span>
                    </li>
                    <li class="flex items-center gap-2">
                        <span>📞</span>
                        <span>+33 1 23 45 67 89</span>
                    </li>
                    <li class="flex items-center gap-2">
                        <span>📍</span>
                        <span>Paris, France</span>
                    </li>
                </ul>
            </div>
        </div>

        <!-- Bottom Bar -->
        <div class="border-t border-gray-200/50 pt-8 flex flex-col md:flex-row items-center justify-between gap-4">
            <p class="text-gray-600 text-sm font-light">&copy; 2024 MediBook. Tous droits réservés.</p>
            <div class="flex items-center gap-6">
                <a href="#" class="text-gray-600 hover:text-purple-600 transition">
                    <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24">
                        <path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/>
                    </svg>
                </a>
                <a href="#" class="text-gray-600 hover:text-purple-600 transition">
                    <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24">
                        <path d="M23.953 4.57a10 10 0 01-2.825.775 4.958 4.958 0 002.163-2.723c-.951.555-2.005.959-3.127 1.184a4.92 4.92 0 00-8.384 4.482C7.69 8.095 4.067 6.13 1.64 3.162a4.822 4.822 0 00-.666 2.475c0 1.71.87 3.213 2.188 4.096a4.904 4.904 0 01-2.228-.616v.06a4.923 4.923 0 003.946 4.827 4.996 4.996 0 01-2.212.085 4.936 4.936 0 004.604 3.417 9.867 9.867 0 01-6.102 2.105c-.39 0-.779-.023-1.17-.067a13.995 13.995 0 007.557 2.209c9.053 0 13.998-7.496 13.998-13.985 0-.21 0-.42-.015-.63A9.935 9.935 0 0024 4.59z"/>
                    </svg>
                </a>
                <a href="#" class="text-gray-600 hover:text-purple-600 transition">
                    <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24">
                        <path d="M12 0C8.74 0 8.333.015 7.053.072 5.775.132 4.905.333 4.14.63c-.789.306-1.459.717-2.126 1.384S.935 3.35.63 4.14C.333 4.905.131 5.775.072 7.053.012 8.333 0 8.74 0 12s.015 3.667.072 4.947c.06 1.277.261 2.148.558 2.913.306.788.717 1.459 1.384 2.126.667.666 1.336 1.079 2.126 1.384.766.296 1.636.499 2.913.558C8.333 23.988 8.74 24 12 24s3.667-.015 4.947-.072c1.277-.06 2.148-.262 2.913-.558.788-.306 1.459-.718 2.126-1.384.666-.667 1.079-1.335 1.384-2.126.296-.765.499-1.636.558-2.913.06-1.28.072-1.687.072-4.947s-.015-3.667-.072-4.947c-.06-1.277-.262-2.149-.558-2.913-.306-.789-.718-1.459-1.384-2.126C21.319 1.347 20.651.935 19.86.63c-.765-.297-1.636-.499-2.913-.558C15.667.012 15.26 0 12 0zm0 2.16c3.203 0 3.585.016 4.85.071 1.17.055 1.805.249 2.227.415.562.217.96.477 1.382.896.419.42.679.819.896 1.381.164.422.36 1.057.413 2.227.057 1.266.07 1.646.07 4.85s-.015 3.585-.074 4.85c-.061 1.17-.256 1.805-.421 2.227-.224.562-.479.96-.899 1.382-.419.419-.824.679-1.38.896-.42.164-1.065.36-2.235.413-1.274.057-1.649.07-4.859.07-3.211 0-3.586-.015-4.859-.074-1.171-.061-1.816-.256-2.236-.421-.569-.224-.96-.479-1.379-.899-.421-.419-.69-.824-.9-1.38-.165-.42-.359-1.065-.42-2.235-.045-1.26-.061-1.649-.061-4.844 0-3.196.016-3.586.061-4.861.061-1.17.255-1.814.42-2.234.21-.57.479-.96.9-1.381.419-.419.81-.689 1.379-.898.42-.166 1.051-.361 2.221-.421 1.275-.045 1.65-.06 4.859-.06l.045.03zm0 3.678c-3.405 0-6.162 2.76-6.162 6.162 0 3.405 2.76 6.162 6.162 6.162 3.405 0 6.162-2.76 6.162-6.162 0-3.405-2.76-6.162-6.162-6.162zM12 16c-2.21 0-4-1.79-4-4s1.79-4 4-4 4 1.79 4 4-1.79 4-4 4zm7.846-10.405c0 .795-.646 1.44-1.44 1.44-.795 0-1.44-.646-1.44-1.44 0-.794.646-1.439 1.44-1.439.793-.001 1.44.645 1.44 1.439z"/>
                    </svg>
                </a>
            </div>
        </div>
    </div>
</footer>

<!-- JavaScript -->
<script>

        flatpickr("#datePicker", {
            locale: "fr",
            dateFormat: "d/m/Y",
            minDate: "today",
            disable : false,
        });
</script>

</body>
</html>