<!-- Menu -->
<aside id="layout-menu" class="layout-menu menu-vertical menu bg-menu-theme">
    <div class="app-brand demo">
        <a href="index.html" class="app-brand-link">
            <span class="app-brand-logo demo">
                <!-- SVG Logo here -->
            </span>
            <span class="app-brand-text demo menu-text fw-bolder ms-2">{{ __('menu.brand_name') }}</span>
        </a>

        <a href="javascript:void(0);" class="layout-menu-toggle menu-link text-large ms-auto d-block d-xl-none">
            <i class="bx bx-chevron-left bx-sm align-middle"></i>
        </a>
    </div>

    <div class="menu-inner-shadow"></div>

    @php
        $admin_links = [
            [
                'label' => __('menu.dashboard'),
                'href' => route('admin.dashboard'),
                'is_active' => request()->routeIs('admin.dashboard'),
                'icon' => 'bx-home-circle',
            ],
            [
                'label' => __('menu.categories'),
                'href' => route('admin.categories.index'),
                'is_active' => request()->routeIs('admin.categories.*'),
                'icon' => 'bx-copy',
            ],
            [
                'label' => __('menu.departments'),
                'href' => route('admin.departments.index'),
                'is_active' => request()->routeIs('admin.departments.*'),
                'icon' => 'bx-building',
            ],
            [
                'label' => __('menu.complaints'),
                'href' => route('admin.complaints.index'),
                'is_active' => request()->routeIs('admin.complaints.*'),
                'icon' => 'bx-receipt',
            ],
            [
                'label' => __('menu.staffs'),
                'href' => route('admin.staffs.index'),
                'is_active' => request()->routeIs('admin.staffs.*'),
                'icon' => 'bx-user',
            ],
        ];

        $student_links = [
            [
                'label' => __('menu.dashboard'),
                'href' => route('dashboard'),
                'is_active' => request()->routeIs('dashboard'),
                'icon' => 'bx-home-circle',
            ],
            [
                'label' => __('menu.complaints'),
                'href' => route('complaints.index'),
                'is_active' => request()->routeIs('complaints.*'),
                'icon' => 'bx-receipt',
            ],
        ];

        $links = [
            'admin' => $admin_links,
            'student' => $student_links,
        ];

        $role = auth()->user()->role;
    @endphp

    <ul class="menu-inner py-1">
        @foreach ($links[$role] as $link)
            <li class="menu-item {{ $link['is_active'] ? 'active' : '' }}">
                <a href="{{ $link['href'] }}" class="menu-link">
                    <i class="menu-icon tf-icons bx {{ $link['icon'] }}"></i>
                    <div>{{ $link['label'] }}</div>
                </a>
            </li>
        @endforeach
    </ul>
</aside>
<!-- / Menu -->
