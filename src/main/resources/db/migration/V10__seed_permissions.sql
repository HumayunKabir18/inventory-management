INSERT INTO permissions (code, name, module, description)
VALUES

-- ===========================
-- DASHBOARD
-- ===========================
('DASHBOARD_VIEW', 'View Dashboard', 'DASHBOARD', 'Allows viewing dashboard'),

-- ===========================
-- USERS
-- ===========================
('USER_VIEW', 'View Users', 'USER', 'Allows viewing users'),
('USER_CREATE', 'Create User', 'USER', 'Allows creating users'),
('USER_UPDATE', 'Update User', 'USER', 'Allows updating users'),
('USER_DELETE', 'Delete User', 'USER', 'Allows deleting users'),
('USER_RESET_PASSWORD', 'Reset User Password', 'USER', 'Allows resetting user passwords'),

-- ===========================
-- ROLES
-- ===========================
('ROLE_VIEW', 'View Roles', 'ROLE', 'Allows viewing roles'),
('ROLE_CREATE', 'Create Role', 'ROLE', 'Allows creating roles'),
('ROLE_UPDATE', 'Update Role', 'ROLE', 'Allows updating roles'),
('ROLE_DELETE', 'Delete Role', 'ROLE', 'Allows deleting roles'),

-- ===========================
-- PRODUCTS
-- ===========================
('PRODUCT_VIEW', 'View Products', 'PRODUCT', 'Allows viewing products'),
('PRODUCT_CREATE', 'Create Product', 'PRODUCT', 'Allows creating products'),
('PRODUCT_UPDATE', 'Update Product', 'PRODUCT', 'Allows updating products'),
('PRODUCT_DELETE', 'Delete Product', 'PRODUCT', 'Allows deleting products'),
('PRODUCT_IMPORT', 'Import Products', 'PRODUCT', 'Allows importing products'),
('PRODUCT_EXPORT', 'Export Products', 'PRODUCT', 'Allows exporting products'),

-- ===========================
-- CATEGORIES
-- ===========================
('CATEGORY_VIEW', 'View Categories', 'CATEGORY', 'Allows viewing categories'),
('CATEGORY_CREATE', 'Create Category', 'CATEGORY', 'Allows creating categories'),
('CATEGORY_UPDATE', 'Update Category', 'CATEGORY', 'Allows updating categories'),
('CATEGORY_DELETE', 'Delete Category', 'CATEGORY', 'Allows deleting categories'),

-- ===========================
-- BRANDS
-- ===========================
('BRAND_VIEW', 'View Brands', 'BRAND', 'Allows viewing brands'),
('BRAND_CREATE', 'Create Brand', 'BRAND', 'Allows creating brands'),
('BRAND_UPDATE', 'Update Brand', 'BRAND', 'Allows updating brands'),
('BRAND_DELETE', 'Delete Brand', 'BRAND', 'Allows deleting brands'),

-- ===========================
-- CUSTOMERS
-- ===========================
('CUSTOMER_VIEW', 'View Customers', 'CUSTOMER', 'Allows viewing customers'),
('CUSTOMER_CREATE', 'Create Customer', 'CUSTOMER', 'Allows creating customers'),
('CUSTOMER_UPDATE', 'Update Customer', 'CUSTOMER', 'Allows updating customers'),
('CUSTOMER_DELETE', 'Delete Customer', 'CUSTOMER', 'Allows deleting customers'),
('CUSTOMER_DUE_PAYMENT', 'Receive Customer Due Payment', 'CUSTOMER', 'Allows receiving customer due payments'),

-- ===========================
-- SUPPLIERS
-- ===========================
('SUPPLIER_VIEW', 'View Suppliers', 'SUPPLIER', 'Allows viewing suppliers'),
('SUPPLIER_CREATE', 'Create Supplier', 'SUPPLIER', 'Allows creating suppliers'),
('SUPPLIER_UPDATE', 'Update Supplier', 'SUPPLIER', 'Allows updating suppliers'),
('SUPPLIER_DELETE', 'Delete Supplier', 'SUPPLIER', 'Allows deleting suppliers'),
('SUPPLIER_PAYMENT', 'Pay Supplier Due', 'SUPPLIER', 'Allows paying supplier dues'),

-- ===========================
-- PURCHASES
-- ===========================
('PURCHASE_VIEW', 'View Purchases', 'PURCHASE', 'Allows viewing purchases'),
('PURCHASE_CREATE', 'Create Purchase', 'PURCHASE', 'Allows creating purchases'),
('PURCHASE_UPDATE', 'Update Purchase', 'PURCHASE', 'Allows updating purchases'),
('PURCHASE_CANCEL', 'Cancel Purchase', 'PURCHASE', 'Allows cancelling purchases'),
('PURCHASE_RETURN', 'Return Purchase', 'PURCHASE', 'Allows returning purchased items'),

-- ===========================
-- SALES
-- ===========================
('SALE_VIEW', 'View Sales', 'SALE', 'Allows viewing sales'),
('SALE_CREATE', 'Create Sale', 'SALE', 'Allows creating sales'),
('SALE_CANCEL', 'Cancel Sale', 'SALE', 'Allows cancelling sales'),
('SALE_RETURN', 'Return Sale', 'SALE', 'Allows returning sold items'),
('SALE_DISCOUNT', 'Apply Sale Discount', 'SALE', 'Allows applying discounts'),

-- ===========================
-- STOCK
-- ===========================
('STOCK_VIEW', 'View Stock', 'STOCK', 'Allows viewing stock'),
('STOCK_ADJUST', 'Adjust Stock', 'STOCK', 'Allows stock adjustments'),
('STOCK_TRANSFER', 'Transfer Stock', 'STOCK', 'Allows transferring stock between branches'),
('STOCK_COUNT', 'Stock Count', 'STOCK', 'Allows stock counting'),

-- ===========================
-- REPORTS
-- ===========================
('REPORT_VIEW', 'View Reports', 'REPORT', 'Allows viewing reports'),
('REPORT_EXPORT', 'Export Reports', 'REPORT', 'Allows exporting reports'),

-- ===========================
-- SETTINGS
-- ===========================
('SETTING_VIEW', 'View Settings', 'SETTING', 'Allows viewing settings'),
('SETTING_UPDATE', 'Update Settings', 'SETTING', 'Allows updating settings');