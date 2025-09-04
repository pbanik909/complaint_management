<!DOCTYPE html>
<html lang="{{ app()->getLocale() }}">

<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0" />

    <title>{{ __('site_title') }}</title>
    <meta name="description" content="{{ __('site_description') }}">

    <!-- Favicon -->
    <link rel="icon" type="image/x-icon" href="{{ asset('assets/img/favicon/favicon.ico') }}" />

    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Public+Sans:wght@300;400;500;600;700&display=swap"
        rel="stylesheet" />

    <!-- Icons -->
    <link rel="stylesheet" href="{{ asset('assets/vendor/fonts/boxicons.css') }}" />

    <!-- Core CSS -->
    <link rel="stylesheet" href="{{ asset('assets/vendor/css/core.css') }}" />
    <link rel="stylesheet" href="{{ asset('assets/vendor/css/theme-default.css') }}" />
    <link rel="stylesheet" href="{{ asset('assets/css/demo.css') }}" />

    <!-- Vendors CSS -->
    <link rel="stylesheet" href="{{ asset('assets/vendor/libs/perfect-scrollbar/perfect-scrollbar.css') }}" />

    <!-- SweetAlert -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <!-- Alpine -->
    <script defer src="https://cdn.jsdelivr.net/npm/alpinejs@3.x.x/dist/cdn.min.js"></script>

    <!-- Animate.css for animations -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />

    <style>
        :root {
            --primary-gradient: linear-gradient(90deg, #4facfe 0%, #00f2fe 100%);
            --secondary-gradient: linear-gradient(90deg, #ff6b6b 0%, #ff8e53 100%);
            --dark-blue: #1a56db;
            --light-blue: #e1f0ff;
        }

        body {
            background: #f9fbfd;
            font-family: 'Public Sans', sans-serif;
            overflow-x: hidden;
        }

        /* Navbar */
        .main-header {
            backdrop-filter: blur(12px);
            background: rgba(255, 255, 255, 0.95);
            transition: all 0.3s ease;
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.05);
        }

        .main-header .nav-link {
            font-weight: 500;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .main-header .nav-link:hover {
            background: rgba(79, 172, 254, 0.1);
            color: #0d6efd;
            transform: translateY(-2px);
        }

        .navbar-brand {
            font-weight: 700;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-size: 1.5rem;
        }

        /* Hero Section */
        .hero-section {
            padding: 6rem 0 4rem;
            background: url('https://images.unsplash.com/photo-1523050854058-8df90110c9f1?ixlib=rb-4.0.3&auto=format&fit=crop&w=2000&q=80') no-repeat center center;
            background-size: cover;
            position: relative;
            color: white;
        }

        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, rgba(26, 86, 219, 0.85) 0%, rgba(0, 242, 254, 0.85) 100%);
        }

        .hero-content {
            position: relative;
            z-index: 1;
        }

        .hero-title {
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
        }

        .hero-subtitle {
            font-size: 1.25rem;
            margin-bottom: 2rem;
            opacity: 0.9;
        }

        .hero-btn {
            padding: 0.8rem 2rem;
            border-radius: 50px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .hero-btn-primary {
            background: white;
            color: var(--dark-blue);
            border: none;
        }

        .hero-btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }

        .hero-btn-outline {
            border: 2px solid white;
            color: white;
            background: transparent;
            margin-left: 1rem;
        }

        .hero-btn-outline:hover {
            background: white;
            color: var(--dark-blue);
            transform: translateY(-3px);
        }

        /* Features Section */
        .features-section {
            padding: 5rem 0;
            background: white;
        }

        .section-title {
            text-align: center;
            margin-bottom: 3rem;
            font-weight: 700;
            color: #2d3748;
        }

        .section-title span {
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .feature-card {
            border: none;
            border-radius: 15px;
            overflow: hidden;
            transition: all 0.3s ease;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            height: 100%;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
        }

        .feature-icon {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            background: var(--light-blue);
            color: var(--dark-blue);
            font-size: 1.8rem;
        }

        .feature-title {
            font-weight: 600;
            margin-bottom: 1rem;
            color: #2d3748;
        }

        .feature-text {
            color: #718096;
        }

        /* How It Works */
        .how-it-works {
            padding: 5rem 0;
            background: #f7fafc;
        }

        .step-card {
            text-align: center;
            padding: 2rem;
            border-radius: 15px;
            background: white;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            height: 100%;
        }

        .step-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
        }

        .step-number {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: var(--primary-gradient);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            font-weight: 700;
            font-size: 1.2rem;
        }

        /* Stats Section */
        .stats-section {
            padding: 4rem 0;
            background: var(--primary-gradient);
            color: white;
        }

        .stat-item {
            text-align: center;
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .stat-text {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        /* Testimonials */
        .testimonials {
            padding: 5rem 0;
            background: white;
        }

        .testimonial-card {
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            margin: 1rem;
            background: white;
            transition: all 0.3s ease;
        }

        .testimonial-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
        }

        .testimonial-text {
            font-style: italic;
            color: #4a5568;
            margin-bottom: 1.5rem;
            position: relative;
        }

        .testimonial-text::before {
            content: "";
            font-size: 4rem;
            color: #e2e8f0;
            position: absolute;
            top: -1.5rem;
            left: -1rem;
            font-family: Georgia, serif;
        }

        .testimonial-author {
            display: flex;
            align-items: center;
        }

        .testimonial-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: var(--primary-gradient);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            margin-right: 1rem;
        }

        /* CTA Section */
        .cta-section {
            padding: 5rem 0;
            background: var(--secondary-gradient);
            color: white;
            text-align: center;
        }

        .cta-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
        }

        .cta-btn {
            padding: 0.8rem 2.5rem;
            border-radius: 50px;
            background: white;
            color: #ff6b6b;
            font-weight: 600;
            border: none;
            transition: all 0.3s ease;
        }

        .cta-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
        }

        /* Alerts */
        .alert {
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.05);
        }

        /* Footer */
        footer {
            background: #fff;
            border-top: 1px solid #e9ecef;
            padding: 3rem 0;
            margin-top: 4rem;
        }

        footer h5 {
            font-weight: 600;
            margin-bottom: 1rem;
        }

        footer a {
            color: #6c757d;
            text-decoration: none;
            transition: color 0.2s ease;
        }

        footer a:hover {
            color: #0d6efd;
        }

        .footer-bottom {
            border-top: 1px solid #e9ecef;
            margin-top: 2rem;
            padding-top: 1rem;
            font-size: 0.875rem;
            color: #6c757d;
        }

        /* Animations */
        .animate-float {
            animation: float 3s ease-in-out infinite;
        }

        @keyframes float {
            0% {
                transform: translateY(0px);
            }

            50% {
                transform: translateY(-10px);
            }

            100% {
                transform: translateY(0px);
            }
        }

        /* Responsive Adjustments */
        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }

            .hero-subtitle {
                font-size: 1.1rem;
            }

            .hero-btn {
                display: block;
                width: 100%;
                margin-bottom: 1rem;
            }

            .hero-btn-outline {
                margin-left: 0;
            }
        }
    </style>

    @stack('styles')
</head>

<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-light shadow-sm sticky-top py-2 main-header">
        <div class="container">
            <!-- Brand -->
            <a class="navbar-brand d-flex align-items-center" href="{{ route('home') }}">
                <i class="bx bx-buildings me-2 fs-4"></i> ComplaintSys
            </a>

            <!-- Mobile Toggle -->
            <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>

            <!-- Navbar Links -->
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto gap-2">
                    <li class="nav-item">
                        <a class="nav-link px-3" href="{{ route('complaints') }}">
                            <i class="bx bx-file me-1"></i> {{ __('nav_complaints') }}
                        </a>
                    </li>
                    @auth
                        <li class="nav-item">
                            <a class="nav-link px-3" href="{{ get_user_redirect_url() }}">
                                <i class="bx bx-grid-alt me-1"></i> {{ __('nav_dashboard') }}
                            </a>
                        </li>
                    @endauth
                </ul>

                <!-- Right -->
                <ul class="navbar-nav ms-auto">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#"
                                data-bs-toggle="dropdown">{{ strtoupper(app()->getLocale()) }}</a>
                            <ul class="dropdown-menu dropdown-menu-end">
                                <li><a class="dropdown-item" href="{{ route('lang.switch', 'en') }}">English</a></li>
                                <li><a class="dropdown-item" href="{{ route('lang.switch', 'bn') }}">বাংলা</a></li>
                            </ul>
                        </li>
                    </ul>
                    @auth
                        <!-- Dropdown -->
                        <li class="nav-item dropdown">
                            <button class="btn dropdown-toggle d-flex align-items-center border-0 shadow-none"
                                type="button" data-bs-toggle="dropdown">
                                <div class="avatar avatar-sm rounded-circle me-2 text-white d-flex align-items-center justify-content-center"
                                    style="background: var(--bs-primary); width: 36px; height: 36px;">
                                    {{ strtoupper(substr(auth()->user()->name, 0, 2)) }}
                                </div>
                                <span class="fw-semibold d-none d-md-inline">{{ auth()->user()->name }}</span>
                            </button>
                            <ul class="dropdown-menu dropdown-menu-end shadow-sm rounded-3 p-2">
                                <li class="dropdown-header text-center">
                                    <div class="avatar rounded-circle text-white mx-auto mb-2 d-flex align-items-center justify-content-center"
                                        style="background: var(--bs-primary); width: 60px; height: 60px; font-size: 1.5rem;">
                                        {{ strtoupper(substr(auth()->user()->name, 0, 2)) }}
                                    </div>
                                    <h6 class="fw-bold mb-0">{{ auth()->user()->name }}</h6>
                                    <small class="text-muted">{{ auth()->user()->email }}</small>
                                </li>
                                <li>
                                    <hr class="dropdown-divider">
                                </li>
                                <li>
                                    <a class="dropdown-item" href="{{ get_user_redirect_url() }}">
                                        <i class="bx bx-user me-2 text-primary"></i> {{ __('nav_dashboard') }}
                                    </a>
                                </li>
                                @if (auth()->user()->role == 'student')
                                    <li>
                                        <a class="dropdown-item" href="{{ route('complaints.create') }}">
                                            <i class="bx bx-plus me-2 text-success"></i> {{ __('nav_new_complaint') }}
                                        </a>
                                    </li>
                                @endif
                                <li>
                                    <hr class="dropdown-divider">
                                </li>
                                <li>
                                    <form method="POST" action="{{ route('logout') }}">
                                        @csrf
                                        <button type="submit" class="dropdown-item text-danger">
                                            <i class="bx bx-power-off me-2"></i> {{ __('nav_logout') }}
                                        </button>
                                    </form>
                                </li>
                            </ul>
                        </li>
                    @else
                        <li class="nav-item">
                            <a class="nav-link px-3" href="{{ route('login') }}">
                                <i class="bx bx-log-in me-1"></i> {{ __('nav_login') }}
                            </a>
                        </li>
                    @endauth
                </ul>
            </div>
        </div>
    </nav>

    <!-- Flash Messages -->
    <div class="container">
        @foreach (['success' => 'check-circle', 'error' => 'error-circle', 'warning' => 'error', 'info' => 'info-circle'] as $msg => $icon)
            @if (session($msg))
                <div class="alert alert-{{ $msg }} alert-dismissible fade show" role="alert">
                    <i class="bx bx-{{ $icon }} me-2"></i> {{ session($msg) }}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            @endif
        @endforeach
    </div>

    <!-- Main Content -->
    <main>
        @yield('content')
    </main>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="row gy-4">
                <div class="col-md-4">
                    <h5>{{ __('brand_name') }}</h5>
                    <p class="text-muted">{{ __('footer_description') }}</p>
                </div>
                <div class="col-md-2">
                    <h5>{{ __('footer_quick_links') }}</h5>
                    <ul class="list-unstyled">
                        <li><a href="#">{{ __('footer_help_center') }}</a></li>
                        <li><a href="#">{{ __('footer_privacy_policy') }}</a></li>
                        <li><a href="#">{{ __('footer_terms_conditions') }}</a></li>
                    </ul>
                </div>
                <div class="col-md-3">
                    <h5>{{ __('footer_support') }}</h5>
                    <ul class="list-unstyled">
                        <li><a href="#">{{ __('footer_help_center') }}</a></li>
                        <li><a href="#">{{ __('footer_privacy_policy') }}</a></li>
                        <li><a href="#">{{ __('footer_terms_conditions') }}</a></li>
                    </ul>
                </div>
                <div class="col-md-3">
                    <h5>{{ __('footer_contact') }}</h5>
                    <p class="text-muted mb-1"><i class="bx bx-envelope me-1"></i> {{ __('footer_email') }}</p>
                    <p class="text-muted"><i class="bx bx-phone me-1"></i> {{ __('footer_phone') }}</p>
                </div>
            </div>
            <div class="footer-bottom text-center">
                © {{ date('Y') }} {{ __('brand_name') }}. {{ __('footer_rights') }}
            </div>
        </div>
    </footer>

    <!-- Core JS -->
    <script src="{{ asset('assets/vendor/libs/jquery/jquery.js') }}"></script>
    <script src="{{ asset('assets/vendor/libs/popper/popper.js') }}"></script>
    <script src="{{ asset('assets/vendor/js/bootstrap.js') }}"></script>

    <script>
        // Animation on scroll
        document.addEventListener('DOMContentLoaded', function() {
            // Animate elements when they come into view
            const animatedElements = document.querySelectorAll('.animate__animated');

            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        const animation = entry.target.getAttribute('data-animation');
                        entry.target.classList.add(animation);
                        observer.unobserve(entry.target);
                    }
                });
            }, {
                threshold: 0.1
            });

            animatedElements.forEach(element => {
                observer.observe(element);
            });

            // Counter animation for stats
            const counters = document.querySelectorAll('.stat-number');
            const speed = 200;

            counters.forEach(counter => {
                const target = +counter.getAttribute('data-count');
                const count = +counter.innerText;
                const increment = Math.ceil(target / speed);

                if (count < target) {
                    let current = count;
                    const updateCount = () => {
                        current += increment;
                        if (current < target) {
                            counter.innerText = current;
                            setTimeout(updateCount, 1);
                        } else {
                            counter.innerText = target;
                        }
                    };
                    updateCount();
                }
            });
        });
    </script>

    @stack('scripts')
</body>

</html>
