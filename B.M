<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>B.M - متجر منتجات الإنترنت</title>
  <!-- Bootstrap RTL CSS -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.rtl.min.css">
  <!-- Bootstrap Icons -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
  <style>
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f8f9fa;
    }
    .navbar-brand {
      font-weight: bold;
      font-size: 1.8rem;
      color: #0d6efd !important;
    }
    .hero {
      background: linear-gradient(135deg, #0d6efd 0%, #6610f2 100%);
      color: white;
      padding: 4rem 0;
      border-radius: 0 0 2rem 2rem;
      margin-bottom: 2rem;
    }
    .product-card {
      border: none;
      border-radius: 1rem;
      overflow: hidden;
      transition: transform 0.2s, box-shadow 0.2s;
      background: white;
    }
    .product-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 25px rgba(0,0,0,0.1);
    }
    .product-icon {
      width: 100%;
      height: 160px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 4rem;
      background: #e9ecef;
      color: #495057;
    }
    .price {
      font-size: 1.5rem;
      font-weight: bold;
      color: #0d6efd;
    }
    .cart-badge {
      position: relative;
      top: -8px;
      right: -5px;
      font-size: 0.7rem;
    }
    .offcanvas-header {
      background: #0d6efd;
      color: white;
    }
    .offcanvas-body .cart-item {
      border-bottom: 1px solid #eee;
      padding: 0.75rem 0;
    }
    .remove-btn {
      color: #dc3545;
      cursor: pointer;
      background: none;
      border: none;
    }
    .quantity-input {
      width: 60px;
      text-align: center;
    }
    .toast-container {
      z-index: 1055;
    }
    footer {
      background: #212529;
      color: #ccc;
      padding: 2rem 0;
      margin-top: 3rem;
    }
  </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
  <div class="container">
    <a class="navbar-brand" href="#">B.M</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="mainNav">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item"><a class="nav-link active" href="#home">الرئيسية</a></li>
        <li class="nav-item"><a class="nav-link" href="#products">المنتجات</a></li>
        <li class="nav-item"><a class="nav-link" href="#about">من نحن</a></li>
        <li class="nav-item"><a class="nav-link" href="#contact">اتصل بنا</a></li>
      </ul>
      <div>
        <button class="btn btn-outline-primary position-relative" type="button" data-bs-toggle="offcanvas" data-bs-target="#cartOffcanvas" aria-controls="cartOffcanvas">
          <i class="bi bi-cart3"></i> السلة
          <span id="cartCount" class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger cart-badge">
            0
          </span>
        </button>
        <button class="btn btn-link text-dark ms-2" title="بحث"><i class="bi bi-search"></i></button>
      </div>
    </div>
  </div>
</nav>

<!-- Hero Section -->
<section id="home" class="hero text-center">
  <div class="container">
    <h1 class="display-4 fw-bold">أفضل منتجات الإنترنت في مكان واحد</h1>
    <p class="lead mb-4">استضافة، دومينات، VPN، قوالب، دورات وأكثر - ابدأ نجاحك الرقمي مع <strong>B.M</strong></p>
    <a href="#products" class="btn btn-light btn-lg px-4 py-2 fw-bold">تسوق الآن</a>
  </div>
</section>

<!-- Products Section -->
<section id="products" class="container my-5">
  <h2 class="text-center mb-4">منتجاتنا المميزة</h2>
  <div class="row g-4" id="productsContainer">
    <!-- Products will be injected here by JS -->
  </div>
</section>

<!-- About Section -->
<section id="about" class="container my-5 text-center">
  <h2>من نحن</h2>
  <p class="lead mx-auto" style="max-width: 700px;">متجر <strong>B.M</strong> هو وجهتك الأولى لشراء كل ما تحتاجه في عالم الإنترنت، نقدم منتجات رقمية عالية الجودة بأسعار تنافسية مع دعم فني متميز.</p>
</section>

<!-- Contact Section -->
<section id="contact" class="container my-5">
  <h2 class="text-center mb-4">اتصل بنا</h2>
  <div class="row justify-content-center">
    <div class="col-md-6">
      <form id="contactForm">
        <div class="mb-3">
          <input type="text" class="form-control" placeholder="الاسم" required>
        </div>
        <div class="mb-3">
          <input type="email" class="form-control" placeholder="البريد الإلكتروني" required>
        </div>
        <div class="mb-3">
          <textarea class="form-control" rows="4" placeholder="رسالتك" required></textarea>
        </div>
        <button type="submit" class="btn btn-primary w-100">إرسال</button>
      </form>
    </div>
  </div>
</section>

<!-- Footer -->
<footer class="text-center">
  <div class="container">
    <p class="mb-1">&copy; 2025 B.M - جميع الحقوق محفوظة</p>
    <small>متجر بيع التجزئة لمنتجات الإنترنت</small>
  </div>
</footer>

<!-- Cart Offcanvas -->
<div class="offcanvas offcanvas-start" tabindex="-1" id="cartOffcanvas" aria-labelledby="cartOffcanvasLabel">
  <div class="offcanvas-header">
    <h5 class="offcanvas-title" id="cartOffcanvasLabel"><i class="bi bi-cart-check"></i> سلة المشتريات</h5>
    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="offcanvas" aria-label="Close"></button>
  </div>
  <div class="offcanvas-body">
    <div id="cartItems"></div>
    <div id="cartTotal" class="fw-bold mt-3 text-end"></div>
    <button id="checkoutBtn" class="btn btn-primary w-100 mt-3" data-bs-toggle="modal" data-bs-target="#checkoutModal" disabled>إتمام الشراء</button>
  </div>
</div>

<!-- Checkout Modal -->
<div class="modal fade" id="checkoutModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title">إتمام عملية الدفع</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <form id="checkoutForm">
          <div class="mb-3">
            <label class="form-label">الاسم الكامل</label>
            <input type="text" class="form-control" required>
          </div>
          <div class="mb-3">
            <label class="form-label">البريد الإلكتروني</label>
            <input type="email" class="form-control" required>
          </div>
          <div class="mb-3">
            <label class="form-label">رقم الهاتف</label>
            <input type="tel" class="form-control" required>
          </div>
          <div class="mb-3">
            <label class="form-label">تفاصيل البطاقة (محاكاة)</label>
            <input type="text" class="form-control" placeholder="**** **** **** ****" required>
          </div>
          <div class="d-grid gap-2">
            <button type="submit" class="btn btn-success">تأكيد الطلب</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>

<!-- Success Modal -->
<div class="modal fade" id="successModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content text-center">
      <div class="modal-header bg-success text-white">
        <h5 class="modal-title">تمت العملية بنجاح!</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body py-4">
        <i class="bi bi-check-circle text-success" style="font-size: 4rem;"></i>
        <h4 class="mt-3">شكراً لتسوقك مع B.M</h4>
        <p>تم استلام طلبك وسيتم التواصل معك قريباً.</p>
      </div>
    </div>
  </div>
</div>

<!-- Toast Container -->
<div class="toast-container position-fixed bottom-0 end-0 p-3">
  <div id="addToCartToast" class="toast align-items-center text-bg-success border-0" role="alert" aria-live="assertive" aria-atomic="true">
    <div class="d-flex">
      <div class="toast-body">
        <i class="bi bi-check-circle me-2"></i>تمت الإضافة إلى السلة
      </div>
      <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
    </div>
  </div>
</div>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // ========== بيانات المنتجات ==========
  const products = [
    {
      id: 1,
      name: "استضافة ويب شهرية",
      description: "استضافة سريعة وآمنة مع شهادة SSL مجانية.",
      price: 9.99,
      icon: "☁️"
    },
    {
      id: 2,
      name: "دومين .com",
      description: "حجز نطاق .com لمدة سنة مع حماية الخصوصية.",
      price: 12.49,
      icon: "🌐"
    },
    {
      id: 3,
      name: "خدمة VPN سنوية",
      description: "شبكة خاصة افتراضية بسرعات عالية وبدون تسجيل.",
      price: 49.99,
      icon: "🔒"
    },
    {
      id: 4,
      name: "قالب ووردبريس",
      description: "قالب احترافي متوافق مع الجوال وسهل التخصيص.",
      price: 29.00,
      icon: "🎨"
    },
    {
      id: 5,
      name: "دورة برمجة ويب",
      description: "دورة شاملة لتعلم HTML, CSS, JavaScript.",
      price: 19.99,
      icon: "💻"
    },
    {
      id: 6,
      name: "باقة أدوات SEO",
      description: "تحسين محركات البحث لموقعك مع تقارير شهرية.",
      price: 34.99,
      icon: "📈"
    },
    {
      id: 7,
      name: "حزمة برامج أوفيس",
      description: "ترخيص مدى الحياة لـ Microsoft Office Professional.",
      price: 79.99,
      icon: "📎"
    },
    {
      id: 8,
      name: "شهادة SSL ممتدة",
      description: "حماية متقدمة EV SSL لموقعك تزيد ثقة الزوار.",
      price: 149.99,
      icon: "🔐"
    }
  ];

  // ========== السلة ==========
  let cart = JSON.parse(localStorage.getItem('bmCart')) || [];

  // حفظ السلة في التخزين المحلي
  function saveCart() {
    localStorage.setItem('bmCart', JSON.stringify(cart));
  }

  // تحديث واجهة السلة (العداد + محتوى الأوف كانفس)
  function updateCartUI() {
    const totalItems = cart.reduce((sum, item) => sum + item.quantity, 0);
    document.getElementById('cartCount').textContent = totalItems;

    const cartItemsContainer = document.getElementById('cartItems');
    const totalContainer = document.getElementById('cartTotal');
    const checkoutBtn = document.getElementById('checkoutBtn');

    if (cart.length === 0) {
      cartItemsContainer.innerHTML = '<p class="text-muted text-center mt-4">السلة فارغة</p>';
      totalContainer.innerHTML = '';
      checkoutBtn.disabled = true;
    } else {
      let html = '';
      let total = 0;
      cart.forEach(item => {
        const product = products.find(p => p.id === item.id);
        if (!product) return;
        const lineTotal = product.price * item.quantity;
        total += lineTotal;
        html += `
          <div class="cart-item d-flex justify-content-between align-items-center">
            <div>
              <span class="fw-bold">${product.icon} ${product.name}</span><br>
              <small class="text-muted">${product.price.toFixed(2)} $ × 
                <input type="number" min="1" value="${item.quantity}" class="quantity-input form-control form-control-sm d-inline" 
                  onchange="updateQuantity(${item.id}, this.value)" style="width:70px;">
              </small>
            </div>
            <div class="text-end">
              <strong>${lineTotal.toFixed(2)} $</strong>
              <button class="remove-btn ms-2" onclick="removeFromCart(${item.id})" title="حذف"><i class="bi bi-trash"></i></button>
            </div>
          </div>
        `;
      });
      cartItemsContainer.innerHTML = html;
      totalContainer.innerHTML = `الإجمالي: <span class="text-primary">${total.toFixed(2)} $</span>`;
      checkoutBtn.disabled = false;
    }
  }

  // إضافة منتج إلى السلة
  function addToCart(productId) {
    const existing = cart.find(item => item.id === productId);
    if (existing) {
      existing.quantity += 1;
    } else {
      cart.push({ id: productId, quantity: 1 });
    }
    saveCart();
    updateCartUI();
    // إظهار تنبيه Toast
    const toastEl = document.getElementById('addToCartToast');
    const toast = new bootstrap.Toast(toastEl);
    toast.show();
  }

  // تعديل الكمية
  function updateQuantity(productId, newQty) {
    const qty = parseInt(newQty);
    if (isNaN(qty) || qty < 1) return;
    const item = cart.find(item => item.id === productId);
    if (item) {
      item.quantity = qty;
      saveCart();
      updateCartUI();
    }
  }

  // حذف منتج من السلة
  function removeFromCart(productId) {
    cart = cart.filter(item => item.id !== productId);
    saveCart();
    updateCartUI();
  }

  // عرض المنتجات في الصفحة الرئيسية
  function renderProducts() {
    const container = document.getElementById('productsContainer');
    let html = '';
    products.forEach(product => {
      html += `
        <div class="col-6 col-md-4 col-lg-3">
          <div class="card product-card h-100">
            <div class="product-icon">${product.icon}</div>
            <div class="card-body text-center">
              <h5 class="card-title">${product.name}</h5>
              <p class="card-text text-muted small">${product.description}</p>
              <p class="price">${product.price.toFixed(2)} $</p>
              <button class="btn btn-primary w-100" onclick="addToCart(${product.id})">
                <i class="bi bi-cart-plus"></i> أضف للسلة
              </button>
            </div>
          </div>
        </div>
      `;
    });
    container.innerHTML = html;
  }

  // عملية الدفع الوهمي
  document.getElementById('checkoutForm').addEventListener('submit', function(e) {
    e.preventDefault();
    // إخفاء مودال الدفع
    const checkoutModal = bootstrap.Modal.getInstance(document.getElementById('checkoutModal'));
    checkoutModal.hide();
    // تفريغ السلة
    cart = [];
    saveCart();
    updateCartUI();
    // إظهار مودال النجاح
    const successModal = new bootstrap.Modal(document.getElementById('successModal'));
    successModal.show();
  });

  // نموذج الاتصال (تنبيه بسيط)
  document.getElementById('contactForm').addEventListener('submit', function(e) {
    e.preventDefault();
    alert('تم إرسال رسالتك بنجاح! سنتواصل معك قريباً.');
    this.reset();
  });

  // التنقل السلس عند الضغط على روابط القائمة
  document.querySelectorAll('.nav-link').forEach(link => {
    link.addEventListener('click', function(e) {
      const targetId = this.getAttribute('href');
      if (targetId.startsWith('#')) {
        e.preventDefault();
        const targetSection = document.querySelector(targetId);
        if (targetSection) {
          targetSection.scrollIntoView({ behavior: 'smooth' });
        }
      }
    });
  });

  // التهيئة
  renderProducts();
  updateCartUI();
</script>

</body>
</html>