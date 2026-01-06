// Smooth scrolling and active menu item highlighting for What is FLIM page
document.addEventListener('DOMContentLoaded', function() {
    const menuItems = document.querySelectorAll('.menu-item a');
    const sections = document.querySelectorAll('.content-section');

    // Update active menu item based on scroll position
    function updateActiveMenuItem() {
        let current = '';
        
        sections.forEach(section => {
            const sectionTop = section.offsetTop;
            const sectionHeight = section.clientHeight;
            if (window.pageYOffset >= (sectionTop - 150)) {
                current = section.getAttribute('id');
            }
        });

        menuItems.forEach(item => {
            item.parentElement.classList.remove('active');
            if (item.getAttribute('href') === '#' + current) {
                item.parentElement.classList.add('active');
            }
        });
    }

    // Smooth scroll for menu links
    menuItems.forEach(item => {
        item.addEventListener('click', function(e) {
            e.preventDefault();
            const targetId = this.getAttribute('href');
            const targetSection = document.querySelector(targetId);
            
            if (targetSection) {
                const offsetTop = targetSection.offsetTop - 80;
                window.scrollTo({
                    top: offsetTop,
                    behavior: 'smooth'
                });
            }
        });
    });

    // Update active menu item on scroll
    window.addEventListener('scroll', updateActiveMenuItem);
    
    // Initial update
    updateActiveMenuItem();
});
