@extends('layouts.guest')

@section('content')
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 hero-content">
                    <h1 class="hero-title animate__animated animate__fadeInUp">{{ __('hero.title') }}</h1>
                    <p class="hero-subtitle animate__animated animate__fadeInUp animate__delay-1s">
                        {{ __('hero.subtitle') }}
                    </p>
                    <div class="animate__animated animate__fadeInUp animate__delay-2s">
                        <a href="{{ route('complaints.create') }}" class="btn hero-btn hero-btn-primary">
                            {{ __('hero.file_complaint') }}
                        </a>
                        <a href="#how-it-works" class="btn hero-btn hero-btn-outline">
                            {{ __('hero.how_it_works') }}
                        </a>
                    </div>
                </div>
                <div class="col-lg-6 d-none d-lg-block animate__animated animate__fadeInRight">
                    <img src="https://images.unsplash.com/photo-1579389083078-4e7018379f7e?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80"
                        alt="Complaint Management" class="img-fluid animate-float">
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features-section">
        <div class="container">
            <h2 class="section-title animate__animated animate__fadeIn">{{ __('features.title') }}</h2>
            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="card feature-card animate__animated animate__fadeInUp">
                        <div class="card-body text-center p-4">
                            <div class="feature-icon">
                                <i class="bx bx-time-five"></i>
                            </div>
                            <h4 class="feature-title">{{ __('features.quick_resolution.title') }}</h4>
                            <p class="feature-text">{{ __('features.quick_resolution.text') }}</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="card feature-card animate__animated animate__fadeInUp animate__delay-1s">
                        <div class="card-body text-center p-4">
                            <div class="feature-icon">
                                <i class="bx bx-shield-alt-2"></i>
                            </div>
                            <h4 class="feature-title">{{ __('features.secure_confidential.title') }}</h4>
                            <p class="feature-text">{{ __('features.secure_confidential.text') }}</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="card feature-card animate__animated animate__fadeInUp animate__delay-2s">
                        <div class="card-body text-center p-4">
                            <div class="feature-icon">
                                <i class="bx bx-trending-up"></i>
                            </div>
                            <h4 class="feature-title">{{ __('features.track_progress.title') }}</h4>
                            <p class="feature-text">{{ __('features.track_progress.text') }}</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- How It Works Section -->
    <section class="how-it-works" id="how-it-works">
        <div class="container">
            <h2 class="section-title animate__animated animate__fadeIn">{{ __('how_it_works.title') }}</h2>
            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="step-card animate__animated animate__fadeInLeft">
                        <div class="step-number">1</div>
                        <h4 class="feature-title">{{ __('how_it_works.step1.title') }}</h4>
                        <p class="feature-text">{{ __('how_it_works.step1.text') }}</p>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="step-card animate__animated animate__fadeInUp">
                        <div class="step-number">2</div>
                        <h4 class="feature-title">{{ __('how_it_works.step2.title') }}</h4>
                        <p class="feature-text">{{ __('how_it_works.step2.text') }}</p>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="step-card animate__animated animate__fadeInRight">
                        <div class="step-number">3</div>
                        <h4 class="feature-title">{{ __('how_it_works.step3.title') }}</h4>
                        <p class="feature-text">{{ __('how_it_works.step3.text') }}</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="stats-section">
        <div class="container">
            <div class="row">
                <div class="col-md-3 col-6 mb-4">
                    <div class="stat-item animate__animated animate__fadeIn">
                        <div class="stat-number" data-count="5000">5000+</div>
                        <div class="stat-text">{{ __('stats.resolved') }}</div>
                    </div>
                </div>
                <div class="col-md-3 col-6 mb-4">
                    <div class="stat-item animate__animated animate__fadeIn animate__delay-1s">
                        <div class="stat-number" data-count="95">95%</div>
                        <div class="stat-text">{{ __('stats.satisfaction') }}</div>
                    </div>
                </div>
                <div class="col-md-3 col-6 mb-4">
                    <div class="stat-item animate__animated animate__fadeIn animate__delay-2s">
                        <div class="stat-number" data-count="48">48h</div>
                        <div class="stat-text">{{ __('stats.avg_time') }}</div>
                    </div>
                </div>
                <div class="col-md-3 col-6 mb-4">
                    <div class="stat-item animate__animated animate__fadeIn animate__delay-3s">
                        <div class="stat-number" data-count="12">12</div>
                        <div class="stat-text">{{ __('stats.departments') }}</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials Section -->
    <section class="testimonials">
        <div class="container">
            <h2 class="section-title animate__animated animate__fadeIn">{{ __('testimonials.title') }}</h2>
            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="testimonial-card animate__animated animate__fadeInLeft">
                        <p class="testimonial-text">{{ __('testimonials.1.text') }}</p>
                        <div class="testimonial-author">
                            <div class="testimonial-avatar">JS</div>
                            <div>
                                <h6 class="mb-0">{{ __('testimonials.1.author') }}</h6>
                                <small class="text-muted">{{ __('testimonials.1.role') }}</small>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="testimonial-card animate__animated animate__fadeInUp">
                        <p class="testimonial-text">{{ __('testimonials.2.text') }}</p>
                        <div class="testimonial-author">
                            <div class="testimonial-avatar">SR</div>
                            <div>
                                <h6 class="mb-0">{{ __('testimonials.2.author') }}</h6>
                                <small class="text-muted">{{ __('testimonials.2.role') }}</small>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="testimonial-card animate__animated animate__fadeInRight">
                        <p class="testimonial-text">{{ __('testimonials.3.text') }}</p>
                        <div class="testimonial-author">
                            <div class="testimonial-avatar">PD</div>
                            <div>
                                <h6 class="mb-0">{{ __('testimonials.3.author') }}</h6>
                                <small class="text-muted">{{ __('testimonials.3.role') }}</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta-section">
        <div class="container">
            <h2 class="cta-title animate__animated animate__fadeIn">{{ __('cta.title') }}</h2>
            <p class="mb-4 animate__animated animate__fadeIn animate__delay-1s">{{ __('cta.subtitle') }}</p>
            <a href="{{ route('complaints.create') }}"
                class="btn cta-btn animate__animated animate__fadeIn animate__delay-2s">
                {{ __('cta.button') }}
            </a>
        </div>
    </section>
@endsection
