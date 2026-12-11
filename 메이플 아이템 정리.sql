drop database projectmaple;
create database projectmaple;
use projectmaple;

-- 1. 회원 테이블 (members)
CREATE TABLE members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    birth_date DATETIME,
    age TINYINT UNSIGNED,
    points INT DEFAULT 0,
    height DECIMAL(5, 2),
    bio TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 2. 아이템 기본 정보 테이블 (items)
CREATE TABLE items (
    id INT AUTO_INCREMENT PRIMARY KEY,          -- 아이템 고유 번호 (자동 생성)
    item_name VARCHAR(100) NOT NULL,            -- 아이템 이름
    category ENUM('CONSUME', 'ETC') NOT NULL,    -- 분류 (소비 / 기타)
    description TEXT,                           -- 설명
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 3. 시세 제보 기록 테이블 (item_prices)
CREATE TABLE item_prices (
    id INT AUTO_INCREMENT PRIMARY KEY,          -- 시세 제보 고유 번호
    item_id INT NOT NULL,                       -- 참조 아이템 (items.id)
    member_id INT NOT NULL,                     -- 제보 유저 (members.id)
    world_name VARCHAR(50) NOT NULL,            -- 서버명 (스카니아, 루나 등)
    quantity INT DEFAULT 1,                     -- 거래/제보 수량
    unit_price BIGINT NOT NULL,                 -- 개당 가격 (메소)
    total_price BIGINT NOT NULL,                -- 총 가격 (메소)
    total_quantity BIGINT NULL,
    trade_type ENUM('BUY', 'SELL') DEFAULT 'SELL', -- 거래 유형
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP, -- 제보 시각
    -- ip_address varchar(100) not null,
    FOREIGN KEY (item_id) REFERENCES items(id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE
);
drop table item_prices;
show tables;
desc members;
desc items;
desc item_prices;

SELECT * FROM items 
WHERE category = 'CONSUME';

SELECT * FROM items 
WHERE category = 'ETC';

SELECT * FROM items;

SELECT * FROM item_prices;



-- 아이템 기입
INSERT INTO items (item_name, category, description) 
VALUES 
('코어 젬스톤', 'CONSUME', '5차스킬 강화'),
('강렬한 환생의 불꽃', 'CONSUME', '3~7등급 옵션 부여'),
('영원한 환생의 불꽃', 'CONSUME', '4~7등급 옵션 부여'),
('검은 환생의 불꽃', 'CONSUME', '4~7등급 옵션 부여 후 적용 여부를 선택'),
('장인의 큐브', 'CONSUME', '장비의 잠재능력을 최고 유니크 등급까지 재설정'),
('명장의 큐브', 'CONSUME', '장비의 잠재능력을 최고 레전더리 등급까지 재설정'),
('에디셔널 에픽 잠재능력 주문서 100%', 'CONSUME', '에디셔널 잠재능력을 에픽 등급으로 부여'),
('에픽 잠재능력 주문서 100%', 'CONSUME', '잠재능력을 에픽 등급으로 부여'),
('순백의 주문서 10%', 'CONSUME', '주문서 실패로 차감된 업그레이드 가능 횟수를 복구'),
('이노센트 주문서 50%', 'CONSUME', '잠재능력과 장비 옵션을 제외한 장비의 옵션을 초기화'),
('소형 재물 획득의 비약', 'CONSUME', '메소 획득량 및 드롭률을 20% 증가시키는 비약'),
('소형 경험치 축적의 비약', 'CONSUME', '경험치 획득량을 추가로 증가시키는 비약'),
('주문의 흔적', 'ETC', '장비 주문서 강화에 대량으로 사용되는 기본 재료'),
('태초의 정수', 'ETC', '최고급 장비 및 장신구 제작에 필요한 희귀 연금술 재료'),
('황혼의 정수', 'ETC', '각종 고급 비약 및 포션 제작에 사용되는 정수'),
('영롱한 황혼의 정수', 'ETC', '각종 고급 비약 및 포션 제작에 사용되는 정수'),
('뒤틀린 시간의 정수', 'ETC', '전문기술 연금술 제작에 다량 소요되는 재료'),
('최상급 주문의 정수', 'ETC', '고급 제작에 소요되는 특수 정수'),
('마력의 결정', 'ETC', '장비 분해 및 제작 시 획득/소모되는 기본 결정'),
('현자의 돌', 'ETC', '고급 장비 분해 시 획득하는 연금술 핵심 재료'),
('상급 아이템 결정', 'ETC', '고레벨 장비 분해 시 획득하는 제작 필수 결정'),
('최상급 아이템 결정', 'ETC', '120래밸 이상 장비 분해 시 획득하는 제작 결정');



-- 유저(member_id=1)가 '코어 젬스톤(item_id=1)' 10개를 개당 200만 메소(총 2000만 메소)에 제보
INSERT INTO item_prices (item_id, world_name, quantity, unit_price, total_price, trade_type)
VALUES (1, '베라', 10, 2000000, 20000000, 'BUY');

-- 최근 등록된 전체 시세 목록 출력 (Read / JOIN)
SELECT 
    i.item_name AS 아이템명,
    i.category AS 카테고리,
    p.world_name AS 서버,
    p.quantity AS 수량,
    FORMAT(p.unit_price, 0) AS 개당가격_메소,
    FORMAT(p.total_price, 0) AS 총가격_메소,
    p.created_at AS 제보시간
FROM item_prices p
JOIN items i ON p.item_id = i.id
ORDER BY p.created_at DESC;

 -- 특정 아이템의 서버별 평균 개당 시세 통계 (Read)
SELECT 
    i.item_name AS 아이템명,
    p.world_name AS 서버,
    COUNT(*) AS 제보건수,
    FORMAT(AVG(p.unit_price), 0) AS 평균_개당가격_메소
FROM item_prices p
JOIN items i ON p.item_id = i.id
WHERE i.item_name = '코어 젬스톤'
GROUP BY i.item_name, p.world_name;


ALTER TABLE item_prices ADD COLUMN total_price BIGINT NULL;
ALTER TABLE item_prices ADD COLUMN total_quantity BIGINT NULL;
ALTER TABLE item_prices MODIFY COLUMN member_id INT NULL;

UPDATE item_prices 
SET created_at = NOW() 
WHERE created_at IS NULL AND id > 0;

SET SQL_SAFE_UPDATES = 0;

UPDATE item_prices 
SET created_at = NOW() 
WHERE created_at IS NULL;

SET SQL_SAFE_UPDATES = 1;