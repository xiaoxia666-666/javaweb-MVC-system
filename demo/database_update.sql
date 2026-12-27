-- 这是收货地址管理相关的数据库更新脚本
-- 请注意：数据库已有address表，不需要创建

-- 确保address表中有正确的字段
-- 如果您的address表结构与以下不同，请根据实际情况修改SQL语句
-- address表结构应该包含以下字段：
-- id: 主键
-- province_id: 省份ID
-- city_id: 城市ID
-- region_id: 区/县ID
-- detail: 详细地址
-- town_id: 镇/街道ID
-- street_id: 社区/村ID
-- postcode: 邮政编码
-- customer_id: 客户ID
-- isDefault: 是否默认地址 (1:是, 0:否)

-- 如果缺少isDefault字段，请执行以下SQL
-- ALTER TABLE address ADD COLUMN isDefault CHAR(1) DEFAULT '0' COMMENT '是否默认地址(1:是,0:否)';

-- 查看表的结构，确认字段是否存在
-- DESCRIBE address;

-- 更新数据库表orders中的相关字段说明
-- 注意：如果之前没有这些字段，请先执行添加字段的操作
ALTER TABLE orders MODIFY COLUMN shippingAddress VARCHAR(500) COMMENT '收货地址';
ALTER TABLE orders MODIFY COLUMN shippingName VARCHAR(100) COMMENT '收货人姓名';
ALTER TABLE orders MODIFY COLUMN shippingPhone VARCHAR(20) COMMENT '收货人电话'; 