-- Startups Table: Stores startup information
CREATE TABLE startups (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    domain VARCHAR(100),
    sub_domain VARCHAR(100),
    city VARCHAR(100),
    size INT,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Users Table: Employees of the startup (founders, members)
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'founder', 'member') DEFAULT 'member',
    startup_id INT,
    FOREIGN KEY (startup_id) REFERENCES startups(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Investors Table: Investors who can register and invest in startups
CREATE TABLE investors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    organization VARCHAR(100),
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    domain_of_interest VARCHAR(100),
    investment_type ENUM('Seed', 'Angel', 'Venture Capital', 'Private Equity'),
    status ENUM('pending', 'verified', 'rejected') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Admin Users Table: Admins who manage the platform
CREATE TABLE admin_users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Projects Table: Startups post projects here, including project details such as name, domain, and investment amount required
CREATE TABLE projects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    startup_id INT,  -- The startup that posted the project
    name VARCHAR(100) NOT NULL,  -- Project name
    description TEXT,  -- Detailed description of the project
    domain VARCHAR(100),  -- The domain/sub-domain of the project
    investment_required BIGINT,  -- Investment required for the project
    status ENUM('open', 'closed') DEFAULT 'open',  -- Status of the project
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,  -- Timestamp of project creation
    FOREIGN KEY (startup_id) REFERENCES startups(id)  -- Link to the startup
);

-- Collaboration Requests Table: Startups can apply for collaboration on posted projects
CREATE TABLE collaboration_requests (
    id INT PRIMARY KEY AUTO_INCREMENT,
    from_startup_id INT,  -- The startup requesting collaboration
    to_startup_id INT,    -- The startup that posted the project
    project_id INT,       -- The project being applied for collaboration
    status ENUM('pending', 'accepted', 'rejected') DEFAULT 'pending',  -- Status of collaboration
    purpose TEXT,         -- Purpose of collaboration
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,  -- Timestamp of request creation
    FOREIGN KEY (from_startup_id) REFERENCES startups(id), 
    FOREIGN KEY (to_startup_id) REFERENCES startups(id),
    FOREIGN KEY (project_id) REFERENCES projects(id)  -- Link to the project
);

-- Messages Table (Optional): Communication between startups or investors
CREATE TABLE messages (
    id INT PRIMARY KEY AUTO_INCREMENT,
    sender_id INT,
    receiver_id INT,
    sender_type ENUM('startup', 'investor') DEFAULT 'startup',
    receiver_type ENUM('startup', 'investor') DEFAULT 'startup',
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_id) REFERENCES startups(id) ON DELETE CASCADE,
    FOREIGN KEY (receiver_id) REFERENCES startups(id) ON DELETE CASCADE
);


-- Verification Tokens Table: For email verification
CREATE TABLE verification_tokens (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_type ENUM('startup', 'investor', 'admin'),
    user_id INT,
    token VARCHAR(255),
    is_used BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Invitations Table: Startup invites employees via email
CREATE TABLE invitations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    startup_id INT,
    email VARCHAR(100),
    token VARCHAR(100),
    role ENUM('founder', 'member') DEFAULT 'member',
    status ENUM('pending', 'accepted', 'expired') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (startup_id) REFERENCES startups(id)
);






