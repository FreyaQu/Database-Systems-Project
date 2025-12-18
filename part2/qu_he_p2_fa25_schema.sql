-- -----------------------------------------------------
-- Part 1: CREATE TABLE Statements
-- -----------------------------------------------------

-- ======== Section: Payments ========

CREATE TABLE Invoice (
    InvoiceNumber    VARCHAR(255)  NOT NULL,
    BAcctName        VARCHAR(255),
    BAcctName2       VARCHAR(255),
    BillingAddress1  VARCHAR(255),
    BillingAddress2  VARCHAR(255),
    BillingCity      VARCHAR(255),
    BillingState     VARCHAR(255),
    BillingZip       VARCHAR(255),
    CustomerID       INT,
    PaidDate         DATE,
    DueDate          DATE,
    RunDate          DATE,
    PRIMARY KEY (InvoiceNumber)
);



CREATE TABLE InvoiceDetail (
    InvoiceNumber          VARCHAR(255)    NOT NULL,
    InvoiceLineNumber      VARCHAR(255)    NOT NULL,
    BAcctName              VARCHAR(255),
    BillingAddress1        VARCHAR(255),
    BillingAddress2        VARCHAR(255),
    BillingCity            VARCHAR(255),
    BillingState           VARCHAR(255),
    BillingZip             VARCHAR(255),
    BAcctName2             VARCHAR(255),
    ContractNumber         VARCHAR(255),
    DetailID               VARCHAR(255),
    ConversionPendingFlag  BIT,
    PaidAheadFlag          BIT,
    PremiumSubTotal        DECIMAL(18, 4),
    LineOfBusiness         VARCHAR(255),
    SeriesName             VARCHAR(255),
    PlanName               VARCHAR(255),
    PRIMARY KEY (InvoiceNumber, InvoiceLineNumber)
);



CREATE TABLE InvoiceDetailActivity (
    InvoiceNumber      VARCHAR(255)  NOT NULL,
    InvoiceLineNumber  VARCHAR(255)  NOT NULL,
    ActivityID         VARCHAR(255)  NOT NULL,
    BAcctName          VARCHAR(255),
    BillingAddress1    VARCHAR(255),
    BillingAddress2    VARCHAR(255),
    BillingCity        VARCHAR(255),
    BillingState       VARCHAR(255),
    BillingZip         VARCHAR(255),
    BAcctName2         VARCHAR(255),
    PRIMARY KEY (InvoiceNumber, InvoiceLineNumber, ActivityID)
);



CREATE TABLE InvoiceGrouping (
    InvoiceNumber      VARCHAR(255)  NOT NULL,
    InvoiceLineNumber  VARCHAR(255)  NOT NULL,
    AccountName        VARCHAR(255)  NOT NULL,
    AccountName2       VARCHAR(255)  NOT NULL,
    LocationAddress1   VARCHAR(255)  NOT NULL,
    LocationAddress2   VARCHAR(255)  NOT NULL,
    LocationCity       VARCHAR(255)  NOT NULL,
    LocationState      VARCHAR(255)  NOT NULL,
    LocationZip        VARCHAR(255)  NOT NULL,
    CompanyCode        VARCHAR(255)  NOT NULL,
    BAcctName          VARCHAR(255)  NOT NULL,
    BAcctName2         VARCHAR(255)  NOT NULL,
    BillingAddress1    VARCHAR(255)  NOT NULL,
    BillingAddress2    VARCHAR(255)  NOT NULL,
    BillingCity        VARCHAR(255)  NOT NULL,
    BillingState       VARCHAR(255)  NOT NULL,
    BillingZip         VARCHAR(255)  NOT NULL,
    StartDate          DATE          NOT NULL,
    PRIMARY KEY (InvoiceNumber, InvoiceLineNumber, AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode, BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip, StartDate)
);



CREATE TABLE BillingAccount_Remittance (
    ContractNumber   VARCHAR(255)  NOT NULL,
    RemittanceDate   DATE          NOT NULL,
    BAcctName        VARCHAR(255)  NOT NULL,
    BAcctName2       VARCHAR(255)  NOT NULL,
    BillingAddress1  VARCHAR(255)  NOT NULL,
    BillingAddress2  VARCHAR(255)  NOT NULL,
    BillingCity      VARCHAR(255)  NOT NULL,
    BillingState     VARCHAR(255)  NOT NULL,
    BillingZip       VARCHAR(255)  NOT NULL,
    PRIMARY KEY (ContractNumber, RemittanceDate, BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip)
);



CREATE TABLE Remittance (
    ContractNumber  VARCHAR(255)  NOT NULL,
    RemitID         VARCHAR(255)  NOT NULL,
    FIName          VARCHAR(255),
    FIAddress1      VARCHAR(255),
    FIPhone         VARCHAR(255),
    FIAddress2      VARCHAR(255),
    FICity          VARCHAR(255),
    FIState         VARCHAR(255),
    FIZip           VARCHAR(255),
    LineOfBusiness  VARCHAR(255),
    SeriesName      VARCHAR(255),
    PlanName        VARCHAR(255),
    CustomerID      INT,
    RemittanceFreq  VARCHAR(255),
    RemittanceDate  DATE,
    PaymentMethod   VARCHAR(255),
    PaymentDate     DATE,
    PRIMARY KEY (ContractNumber, RemitID)
);



-- ======== Section: Group Master / Flex Account ========

CREATE TABLE CompanyCode (
    CompanyCode      VARCHAR(255)  NOT NULL,
    CompanyName      VARCHAR(255),
    LegacyCompanyNo  VARCHAR(255),
    PRIMARY KEY (CompanyCode)
);



CREATE TABLE Account_h (
    AccountName                  VARCHAR(255)    NOT NULL,
    AccountName2                 VARCHAR(255)    NOT NULL,
    LocationAddress1             VARCHAR(255)    NOT NULL,
    LocationAddress2             VARCHAR(255)    NOT NULL,
    LocationCity                 VARCHAR(255)    NOT NULL,
    LocationState                VARCHAR(255)    NOT NULL,
    LocationZip                  VARCHAR(255)    NOT NULL,
    CompanyCode                  VARCHAR(255)    NOT NULL,
    TaxIDNumber                  VARCHAR(255),
    NumberOfEmployees            INT,
    NumberOfEmployeesDate        DATE,
    ActivityStatus               VARCHAR(255),
    ActivityStatusDate           DATE,
    GroupNumber                  VARCHAR(255),
    LegacyFlexID                 VARCHAR(255),
    AccountEstablishedDate       DATE,
    PlanYearStartDate            DATE,
    PlanYearEndDate              DATE,
    SubsequentYearStartDate      DATE,
    IndustryDescription          VARCHAR(255),
    DualCompanyFlag              BIT,
    ComplexAccountFlag           BIT,
    StandardIndustryCode         VARCHAR(255),
    AnnualizedPremium            VARCHAR(255),
    NoOutstandingInvoices        VARCHAR(255),
    NoMonthsInactive             VARCHAR(255),
    LastInvoicePaidDate          DATE,
    LastInvoicePaidDueDate       DATE,
    LastInvoiceGenDate           DATE,
    NextInvoiceGenDate           DATE,
    LastServiceCallDate          DATE,
    LastBillCount                INT,
    DisabilityOfferingStartDate  DATE,
    LocationPhone                VARCHAR(255),
    AddressInformationSource     VARCHAR(255),
    WebAddress                   VARCHAR(255),
    SpecialHandlingCode          VARCHAR(255),
    MultiLocationAccountFlag     BIT,
    PEOFlag                      BIT,
    DisabilityOfferingTaxStatus  VARCHAR(255),
    TransitOneFlag               BIT,
    HSAFlag                      BIT,
    HRAFlag                      BIT,
    DataConfidenceLevel          VARCHAR(255),
    TotalPolicyCount             INT,
    PendingAnnualizedPremium     VARCHAR(255),
    PercentByLineOfBusiness      DECIMAL(18, 4),
    ScheduledLapseDate           DATE,
    PenetrationPercentage        DECIMAL(18, 4),
    NoFSAParticipants            INT,
    PRIMARY KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode)
);



CREATE TABLE AccountRelation (
    AccountName         VARCHAR(255)  NOT NULL,
    AccountName2        VARCHAR(255)  NOT NULL,
    CompanyCode         VARCHAR(255)  NOT NULL,
    LocationAddress1    VARCHAR(255)  NOT NULL,
    LocationAddress2    VARCHAR(255)  NOT NULL,
    LocationCity        VARCHAR(255)  NOT NULL,
    LocationState       VARCHAR(255)  NOT NULL,
    LocationZip         VARCHAR(255)  NOT NULL,
    MasterAcctName      VARCHAR(255)  NOT NULL,
    MasterAcctName2     VARCHAR(255)  NOT NULL,
    MasterAcctAddress1  VARCHAR(255)  NOT NULL,
    MasterAcctAddress2  VARCHAR(255)  NOT NULL,
    MasterAcctCity      VARCHAR(255)  NOT NULL,
    MasterAcctState     VARCHAR(255)  NOT NULL,
    MasterAcctZip       VARCHAR(255)  NOT NULL,
    RelationshipType    VARCHAR(255)  NOT NULL,
    RelationTypeDate    DATE,
    PRIMARY KEY (AccountName, AccountName2, CompanyCode, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, MasterAcctName, MasterAcctName2, MasterAcctAddress1, MasterAcctAddress2, MasterAcctCity, MasterAcctState, MasterAcctZip, RelationshipType)
);



CREATE TABLE AccountEligibility (
    AccountName       VARCHAR(255)  NOT NULL,
    AccountName2      VARCHAR(255)  NOT NULL,
    LocationAddress1  VARCHAR(255)  NOT NULL,
    LocationAddress2  VARCHAR(255)  NOT NULL,
    LocationCity      VARCHAR(255)  NOT NULL,
    LocationState     VARCHAR(255)  NOT NULL,
    LocationZip       VARCHAR(255)  NOT NULL,
    StartDate         DATE          NOT NULL,
    CompanyCode       VARCHAR(255)  NOT NULL,
    Description       VARCHAR(255),
    EndDate           DATE,
    PRIMARY KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, StartDate, CompanyCode)
);



CREATE TABLE Account_Member (
    AccountName                VARCHAR(255)    NOT NULL,
    AccountName2               VARCHAR(255)    NOT NULL,
    LocationAddress1           VARCHAR(255)    NOT NULL,
    LocationAddress2           VARCHAR(255)    NOT NULL,
    LocationCity               VARCHAR(255)    NOT NULL,
    LocationState              VARCHAR(255)    NOT NULL,
    LocationZip                VARCHAR(255)    NOT NULL,
    CustomerID                 INT             NOT NULL,
    StartDate                  DATE            NOT NULL,
    CompanyCode                VARCHAR(255)    NOT NULL,
    FSAContributionAmount      DECIMAL(18, 4),
    CustBAcctDepartmentNumber  VARCHAR(255),
    EndDate                    DATE,
    PRIMARY KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CustomerID, StartDate, CompanyCode)
);



CREATE TABLE AcctAdmin (
    EmailAddress        VARCHAR(255)  NOT NULL,
    AdminLastName       VARCHAR(255),
    AdminFirstName      VARCHAR(255),
    AdminMiddleInitial  VARCHAR(255),
    AdminSuffix         VARCHAR(255),
    AdminAddress1       VARCHAR(255),
    AdminAddress2       VARCHAR(255),
    AdminCity           VARCHAR(255),
    AdminState          VARCHAR(255),
    AdminZip            VARCHAR(255),
    Phone               VARCHAR(255),
    FaxNumber           VARCHAR(255),
    Gender              VARCHAR(255),
    PRIMARY KEY (EmailAddress)
);



CREATE TABLE AdminRole (
    AdminRole         VARCHAR(255)  NOT NULL,
    AdminDescription  VARCHAR(255),
    PRIMARY KEY (AdminRole)
);



CREATE TABLE Acct_AcctAdmin (
    AccountName       VARCHAR(255)  NOT NULL,
    AccountName2      VARCHAR(255)  NOT NULL,
    LocationAddress1  VARCHAR(255)  NOT NULL,
    LocationAddress2  VARCHAR(255)  NOT NULL,
    LocationCity      VARCHAR(255)  NOT NULL,
    LocationState     VARCHAR(255)  NOT NULL,
    LocationZip       VARCHAR(255)  NOT NULL,
    CompanyCode       VARCHAR(255)  NOT NULL,
    EmailAddress      VARCHAR(255)  NOT NULL,
    AdminRole         VARCHAR(255)  NOT NULL,
    PRIMARY KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode, EmailAddress, AdminRole)
);



CREATE TABLE BillingAccount_h (
    BAcctName                   VARCHAR(255)  NOT NULL,
    BAcctName2                  VARCHAR(255)  NOT NULL,
    BillingAddress1             VARCHAR(255)  NOT NULL,
    BillingAddress2             VARCHAR(255)  NOT NULL,
    BillingCity                 VARCHAR(255)  NOT NULL,
    BillingState                VARCHAR(255)  NOT NULL,
    BillingZip                  VARCHAR(255)  NOT NULL,
    GroupNumber                 VARCHAR(255),
    TaxIDNumber                 VARCHAR(255),
    GeoCode                     VARCHAR(255),
    OnlineBillingFlag           BIT,
    ActivityStatus              VARCHAR(255),
    ActivityStatusDate          DATE,
    WebAddress                  VARCHAR(255),
    PayrollProcessorFlag        BIT,
    BillingPhone                VARCHAR(255),
    BillingAcctTypeDate         DATE,
    SpecialHandlingCode         VARCHAR(255),
    ChangeFilesFlag             BIT,
    EnrollmentFileFlag          BIT,
    DebitCardFlag               BIT,
    BillingFileFlag             BIT,
    FTPSite                     VARCHAR(255),
    NextVisitDate               DATE,
    TerritoryName               VARCHAR(255),
    StateOperationName          VARCHAR(255),
    StateOperationDivisionName  VARCHAR(255),
    StateCode                   VARCHAR(255),
    RegionName                  VARCHAR(255),
    StartDate                   DATE,
    PRIMARY KEY (BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip)
);



CREATE TABLE Account_BillingAccount (
    AccountName                           VARCHAR(255)    NOT NULL,
    AccountName2                          VARCHAR(255)    NOT NULL,
    LocationAddress1                      VARCHAR(255)    NOT NULL,
    LocationAddress2                      VARCHAR(255)    NOT NULL,
    LocationCity                          VARCHAR(255)    NOT NULL,
    LocationState                         VARCHAR(255)    NOT NULL,
    LocationZip                           VARCHAR(255)    NOT NULL,
    CompanyCode                           VARCHAR(255)    NOT NULL,
    BAcctName                             VARCHAR(255)    NOT NULL,
    BAcctName2                            VARCHAR(255)    NOT NULL,
    BillingAddress1                       VARCHAR(255)    NOT NULL,
    BillingAddress2                       VARCHAR(255)    NOT NULL,
    BillingCity                           VARCHAR(255)    NOT NULL,
    BillingState                          VARCHAR(255)    NOT NULL,
    BillingZip                            VARCHAR(255)    NOT NULL,
    StartDate                             DATE            NOT NULL,
    RelationshipType                      VARCHAR(255),
    BillingFrequency                      VARCHAR(255),
    NonBillableMonths                     VARCHAR(255),
    EnrollmentPeriodLength                VARCHAR(255),
    FSAClaimsReimbursementMethod          VARCHAR(255),
    FSAPlanType                           VARCHAR(255),
    FSA_URMCap                            VARCHAR(255),
    SpecificationCode                     VARCHAR(255),
    AccountType                           VARCHAR(255),
    RCodeAccountFlag                      BIT,
    RCodeAssocFlag                        BIT,
    RCodeCustomerFlag                     BIT,
    PaymentCardFlag                       BIT,
    DepartmentCode                        VARCHAR(255),
    FICAExemptionFlag                     BIT,
    RailroadTaxExemptionFlag              BIT,
    ContributionPercentage                DECIMAL(18, 4),
    HighDeductibleMedicalPaymentPlanFlag  BIT,
    MedicalHealthInsuranceFlag            BIT,
    SinglePointBillingFlag                BIT,
    ExpressReconciliationFlag             BIT,
    FSAServiceFee                         DECIMAL(18, 4),
    GracePeriodLength                     VARCHAR(255),
    PRIMARY KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode, BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip, StartDate)
);



CREATE TABLE Account_Product (
    LineOfBusiness    VARCHAR(255)  NOT NULL,
    AccountName       VARCHAR(255)  NOT NULL,
    AccountName2      VARCHAR(255)  NOT NULL,
    LocationAddress1  VARCHAR(255)  NOT NULL,
    LocationAddress2  VARCHAR(255)  NOT NULL,
    LocationCity      VARCHAR(255)  NOT NULL,
    LocationState     VARCHAR(255)  NOT NULL,
    LocationZip       VARCHAR(255)  NOT NULL,
    StartDate         DATE          NOT NULL,
    CompanyCode       VARCHAR(255)  NOT NULL,
    EndDate           DATE,
    PRIMARY KEY (LineOfBusiness, AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, StartDate, CompanyCode)
);



CREATE TABLE AccountLegacyAlias (
    AccountName        VARCHAR(255)  NOT NULL,
    AccountName2       VARCHAR(255)  NOT NULL,
    LocationAddress1   VARCHAR(255)  NOT NULL,
    LocationAddress2   VARCHAR(255)  NOT NULL,
    LocationCity       VARCHAR(255)  NOT NULL,
    LocationState      VARCHAR(255)  NOT NULL,
    LocationZip        VARCHAR(255)  NOT NULL,
    AliasSource        VARCHAR(255)  NOT NULL,
    AliasID            VARCHAR(255)  NOT NULL,
    CompanyCode        VARCHAR(255)  NOT NULL,
    AliasName          VARCHAR(255),
    AliasAddress1      VARCHAR(255),
    AliasAddress2      VARCHAR(255),
    AliasCity          VARCHAR(255),
    AliasState         VARCHAR(255),
    AliasZip           VARCHAR(255),
    AliasPhone         VARCHAR(255),
    AliasEmailAddress  VARCHAR(255),
    AliasFax           VARCHAR(255),
    PRIMARY KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, AliasSource, AliasID, CompanyCode)
);



CREATE TABLE LegacyPolicy_Account (
    AccountName       VARCHAR(255)  NOT NULL,
    AccountName2      VARCHAR(255)  NOT NULL,
    LocationAddress1  VARCHAR(255)  NOT NULL,
    LocationAddress2  VARCHAR(255)  NOT NULL,
    LocationCity      VARCHAR(255)  NOT NULL,
    LocationState     VARCHAR(255)  NOT NULL,
    LocationZip       VARCHAR(255)  NOT NULL,
    AliasSource       VARCHAR(255)  NOT NULL,
    AliasID           VARCHAR(255)  NOT NULL,
    CompanyCode       VARCHAR(255)  NOT NULL,
    ContractNumber    VARCHAR(255)  NOT NULL,
    PRIMARY KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, AliasSource, AliasID, CompanyCode, ContractNumber)
);



CREATE TABLE BillingAccountEligibility (
    BAcctName        VARCHAR(255)  NOT NULL,
    BAcctName2       VARCHAR(255)  NOT NULL,
    BillingAddress1  VARCHAR(255)  NOT NULL,
    BillingAddress2  VARCHAR(255)  NOT NULL,
    BillingCity      VARCHAR(255)  NOT NULL,
    BillingState     VARCHAR(255)  NOT NULL,
    BillingZip       VARCHAR(255)  NOT NULL,
    StartDate        DATE          NOT NULL,
    EndDate          DATE,
    Description      VARCHAR(255),
    PRIMARY KEY (BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip, StartDate)
);



CREATE TABLE BAcctAdmin (
    EmailAddress        VARCHAR(255)  NOT NULL,
    AdminLastName       VARCHAR(255),
    AdminFirstName      VARCHAR(255),
    AdminMiddleInitial  VARCHAR(255),
    AdminSuffix         VARCHAR(255),
    AdminAddress1       VARCHAR(255),
    AdminAddress2       VARCHAR(255),
    AdminCity           VARCHAR(255),
    AdminState          VARCHAR(255),
    AdminZip            VARCHAR(255),
    Phone               VARCHAR(255),
    FaxNumber           VARCHAR(255),
    Gender              VARCHAR(255),
    PRIMARY KEY (EmailAddress)
);



CREATE TABLE BAcct_BAcctAdmin (
    BAcctName        VARCHAR(255)  NOT NULL,
    BAcctName2       VARCHAR(255)  NOT NULL,
    BillingAddress1  VARCHAR(255)  NOT NULL,
    BillingAddress2  VARCHAR(255)  NOT NULL,
    BillingCity      VARCHAR(255)  NOT NULL,
    BillingState     VARCHAR(255)  NOT NULL,
    BillingZip       VARCHAR(255)  NOT NULL,
    EmailAddress     VARCHAR(255)  NOT NULL,
    AdminRole        VARCHAR(255)  NOT NULL,
    PRIMARY KEY (BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip, EmailAddress, AdminRole)
);



-- ======== Section: Flex Agreements ========

CREATE TABLE Contract_h (
    ContractNumber           VARCHAR(255)    NOT NULL,
    LineOfBusiness           VARCHAR(255),
    SeriesName               VARCHAR(255),
    PlanName                 VARCHAR(255),
    ActivityStatus           VARCHAR(255),
    ActivityStatusDate       DATE,
    CoverageType             VARCHAR(255),
    BillingMethod            VARCHAR(255),
    AccountName              VARCHAR(255),
    AccountName2             VARCHAR(255),
    LocationAddress1         VARCHAR(255),
    LocationAddress2         VARCHAR(255),
    LocationCity             VARCHAR(255),
    LocationState            VARCHAR(255),
    LocationZip              VARCHAR(255),
    CompanyCode              VARCHAR(255),
    IndividualCompanyCode    VARCHAR(255),
    SuspendCode              VARCHAR(255),
    ExceptionCode            VARCHAR(255),
    ModalPremium             DECIMAL(18, 4),
    AutoPremiumLoan          DECIMAL(18, 4),
    CreditCardNo             VARCHAR(255),
    ExpirationDate           DATE,
    CardType                 VARCHAR(255),
    BankingTransitNumber     VARCHAR(255),
    BankingAccountType       VARCHAR(255),
    BankingAccountNumber     VARCHAR(255),
    PremiumPaymentLimit      DECIMAL(18, 4),
    SubstandardRate          DECIMAL(18, 4),
    ValuationInterestCode    VARCHAR(255),
    SupplementalBenefitPlan  VARCHAR(255),
    SpecialAssemblyCode      VARCHAR(255),
    InForceFlag              BIT,
    PayUpDate                DATE,
    Duration                 VARCHAR(255),
    Language                 VARCHAR(255),
    PMR_DOLLAR_Fields        VARCHAR(255),
    PMR_G3_Fields            VARCHAR(255),
    PMR_QA_Fields            VARCHAR(255),
    PMR_QB_Fields            VARCHAR(255),
    PMR_QC_Fields            VARCHAR(255),
    PMR_S_Fields             VARCHAR(255),
    PRIMARY KEY (ContractNumber)
);



CREATE TABLE Contract_PayAdvance (
    ContractNumber  VARCHAR(255)  NOT NULL,
    LineOfBusiness  VARCHAR(255)  NOT NULL,
    SeriesName      VARCHAR(255)  NOT NULL,
    PlanName        VARCHAR(255)  NOT NULL,
    PMR_G1_Fields   VARCHAR(255),
    PMR_G2_Fields   VARCHAR(255),
    PRIMARY KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName)
);



CREATE TABLE FLEXAgreement (
    ContractNumber  VARCHAR(255)  NOT NULL,
    LineOfBusiness  VARCHAR(255)  NOT NULL,
    SeriesName      VARCHAR(255)  NOT NULL,
    PlanName        VARCHAR(255)  NOT NULL,
    TransitOneFlag  BIT,
    PRIMARY KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName)
);



CREATE TABLE ContractUnderwriting (
    Underwriter     VARCHAR(255)  NOT NULL,
    ContractNumber  VARCHAR(255)  NOT NULL,
    LineOfBusiness  VARCHAR(255)  NOT NULL,
    SeriesName      VARCHAR(255)  NOT NULL,
    PlanName        VARCHAR(255)  NOT NULL,
    PRIMARY KEY (Underwriter, ContractNumber, LineOfBusiness, SeriesName, PlanName)
);



CREATE TABLE UnderWritingImage (
    DocumentID         VARCHAR(255)  NOT NULL,
    Underwriter        VARCHAR(255),
    ContractNumber     VARCHAR(255),
    LineOfBusiness     VARCHAR(255),
    SeriesName         VARCHAR(255),
    PlanName           VARCHAR(255),
    ImageFileLocation  VARCHAR(255),
    Karz               VARCHAR(255),
    DateReceived       DATE,
    PRIMARY KEY (DocumentID)
);



CREATE TABLE LifePolicy (
    ContractNumber         VARCHAR(255)    NOT NULL,
    LineOfBusiness         VARCHAR(255)    NOT NULL,
    SeriesName             VARCHAR(255)    NOT NULL,
    PlanName               VARCHAR(255)    NOT NULL,
    InvestmentCode         VARCHAR(255),
    DeclaredSourceCode     VARCHAR(255),
    InterestType           VARCHAR(255),
    Principal              DECIMAL(18, 4),
    InterestRate           DECIMAL(18, 4),
    AccruedInterest        DECIMAL(18, 4),
    BillingCode            VARCHAR(255),
    PaidToDate             DATE,
    LastActivityDate       DATE,
    LegalLastName          VARCHAR(255),
    LegalFirstName         VARCHAR(255),
    LegalMiddleInitial     VARCHAR(255),
    LegalNameChangeReason  VARCHAR(255),
    CashValue              DECIMAL(18, 4),
    Mortality              DECIMAL(18, 4),
    PMR_D_Fields           VARCHAR(255),
    PRIMARY KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName)
);



CREATE TABLE LifePolicyEvent (
    EventID         VARCHAR(255)  NOT NULL,
    ContractNumber  VARCHAR(255),
    LineOfBusiness  VARCHAR(255),
    SeriesName      VARCHAR(255),
    PlanName        VARCHAR(255),
    PMR_M1_Fields   VARCHAR(255),
    PMR_M4_Fields   VARCHAR(255),
    PMR_M5_Fields   VARCHAR(255),
    PMR_M6_Fields   VARCHAR(255),
    PMR_M7_Fields   VARCHAR(255),
    PRIMARY KEY (EventID)
);



CREATE TABLE AHPolicy (
    ContractNumber  VARCHAR(255)  NOT NULL,
    LineOfBusiness  VARCHAR(255)  NOT NULL,
    SeriesName      VARCHAR(255)  NOT NULL,
    PlanName        VARCHAR(255)  NOT NULL,
    PRIMARY KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName)
);



CREATE TABLE AHPolicyEvent (
    EventID         VARCHAR(255)  NOT NULL,
    ContractNumber  VARCHAR(255),
    LineOfBusiness  VARCHAR(255),
    SeriesName      VARCHAR(255),
    PlanName        VARCHAR(255),
    PMR_M0_Fields   VARCHAR(255),
    PMR_M1_Fields   VARCHAR(255),
    PMR_M2_Fields   VARCHAR(255),
    PMR_M3_Fields   VARCHAR(255),
    PMR_M4_Fields   VARCHAR(255),
    PRIMARY KEY (EventID)
);



CREATE TABLE ContractingPartyRole (
    Role         VARCHAR(255)  NOT NULL,
    Description  VARCHAR(255),
    PRIMARY KEY (Role)
);



CREATE TABLE ContractingPartyInRole (
    ContractNumber  VARCHAR(255)  NOT NULL,
    Role            VARCHAR(255)  NOT NULL,
    CustomerID      INT           NOT NULL,
    PRIMARY KEY (ContractNumber, Role, CustomerID)
);



CREATE TABLE ContractBenefit (
    ContractNumber           VARCHAR(255)  NOT NULL,
    LineOfBusiness           VARCHAR(255)  NOT NULL,
    SeriesName               VARCHAR(255)  NOT NULL,
    PlanName                 VARCHAR(255)  NOT NULL,
    RiderName                VARCHAR(255)  NOT NULL,
    PolicyCountContribution  VARCHAR(255),
    PRIMARY KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName)
);



CREATE TABLE AHBenefit (
    ContractNumber   VARCHAR(255)  NOT NULL,
    LineOfBusiness   VARCHAR(255)  NOT NULL,
    SeriesName       VARCHAR(255)  NOT NULL,
    PlanName         VARCHAR(255)  NOT NULL,
    RiderName        VARCHAR(255)  NOT NULL,
    PMR_A_AH_Fields  VARCHAR(255),
    PMR_X_Fields     VARCHAR(255),
    PRIMARY KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName)
);



CREATE TABLE LifeBenefit (
    ContractNumber     VARCHAR(255)  NOT NULL,
    SeriesName         VARCHAR(255)  NOT NULL,
    LineOfBusiness     VARCHAR(255)  NOT NULL,
    PlanName           VARCHAR(255)  NOT NULL,
    RiderName          VARCHAR(255)  NOT NULL,
    PMR_A_Life_Fields  VARCHAR(255),
    PMR_R_Fields       VARCHAR(255),
    PMR_V_Fields       VARCHAR(255),
    PRIMARY KEY (ContractNumber, SeriesName, LineOfBusiness, PlanName, RiderName)
);



CREATE TABLE LifeFinancial (
    ContractNumber     VARCHAR(255)  NOT NULL,
    SeriesName         VARCHAR(255)  NOT NULL,
    LineOfBusiness     VARCHAR(255)  NOT NULL,
    PlanName           VARCHAR(255)  NOT NULL,
    RiderName          VARCHAR(255)  NOT NULL,
    PMR_E_Life_Fields  VARCHAR(255),
    PMR_F_Life_Fields  VARCHAR(255),
    PRIMARY KEY (ContractNumber, SeriesName, LineOfBusiness, PlanName, RiderName)
);



CREATE TABLE ContractPremium (
    PremiumCode        VARCHAR(255)    NOT NULL,
    ContractNumber     VARCHAR(255)    NOT NULL,
    LineOfBusiness     VARCHAR(255)    NOT NULL,
    SeriesName         VARCHAR(255)    NOT NULL,
    PlanName           VARCHAR(255)    NOT NULL,
    RiderName          VARCHAR(255)    NOT NULL,
    AnnualizedPremium  DECIMAL(18, 4),
    ProcessDate        DATE,
    AppSignDate        DATE,
    PRIMARY KEY (PremiumCode, ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName)
);



CREATE TABLE Premium_MgmtContract (
    ID              VARCHAR(255)    NOT NULL,
    ContractNumber  VARCHAR(255),
    RiderName       VARCHAR(255),
    SitCode         VARCHAR(255),
    WritingNumber   VARCHAR(255),
    Level           VARCHAR(255),
    CompanyCode     VARCHAR(255),
    LineOfBusiness  VARCHAR(255),
    SeriesName      VARCHAR(255),
    PlanName        VARCHAR(255),
    PremiumCode     VARCHAR(255),
    IssueDate       DATE,
    Amount          DECIMAL(18, 4),
    CommissionRate  DECIMAL(18, 4),
    PMR_C_Fields    VARCHAR(255),
    PRIMARY KEY (ID)
);



CREATE TABLE AHPremium (
    ContractNumber   VARCHAR(255)  NOT NULL,
    LineOfBusiness   VARCHAR(255)  NOT NULL,
    SeriesName       VARCHAR(255)  NOT NULL,
    PlanName         VARCHAR(255)  NOT NULL,
    RiderName        VARCHAR(255)  NOT NULL,
    PremiumCode      VARCHAR(255)  NOT NULL,
    PMR_P_AH_Fields  VARCHAR(255),
    PRIMARY KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName, PremiumCode)
);



CREATE TABLE LifePremium (
    ContractNumber     VARCHAR(255)  NOT NULL,
    LineOfBusiness     VARCHAR(255)  NOT NULL,
    SeriesName         VARCHAR(255)  NOT NULL,
    PlanName           VARCHAR(255)  NOT NULL,
    RiderName          VARCHAR(255)  NOT NULL,
    PremiumCode        VARCHAR(255)  NOT NULL,
    PMR_A_Life_Fields  VARCHAR(255),
    PMR_B_Life_Fields  VARCHAR(255),
    PMR_P_Life_Fields  VARCHAR(255),
    PMR_W_Fields       VARCHAR(255),
    PRIMARY KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName, PremiumCode)
);



CREATE TABLE BenefitForBenefitingParty (
    PremiumCode     VARCHAR(255)  NOT NULL,
    ContractNumber  VARCHAR(255)  NOT NULL,
    LineOfBusiness  VARCHAR(255)  NOT NULL,
    SeriesName      VARCHAR(255)  NOT NULL,
    PlanName        VARCHAR(255)  NOT NULL,
    RiderName       VARCHAR(255)  NOT NULL,
    CustomerID      INT           NOT NULL,
    PRIMARY KEY (PremiumCode, ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName, CustomerID)
);



-- ======== Section: Ratebook ========

CREATE TABLE Product_h (
    LineOfBusiness  VARCHAR(255)  NOT NULL,
    Description     VARCHAR(255),
    PRIMARY KEY (LineOfBusiness)
);



CREATE TABLE ProductSeries_h (
    LineOfBusiness  VARCHAR(255)  NOT NULL,
    SeriesName      VARCHAR(255)  NOT NULL,
    Description     VARCHAR(255),
    PRIMARY KEY (LineOfBusiness, SeriesName)
);



CREATE TABLE ProductPlan_h (
    LineOfBusiness        VARCHAR(255)    NOT NULL,
    SeriesName            VARCHAR(255)    NOT NULL,
    PlanName              VARCHAR(255)    NOT NULL,
    RateBookLocationCode  VARCHAR(255),
    PlanCode              VARCHAR(255),
    Description           VARCHAR(255),
    Benefit               VARCHAR(255),
    AnnualizedPremium     DECIMAL(18, 4),
    PRIMARY KEY (LineOfBusiness, SeriesName, PlanName)
);



CREATE TABLE ProductRider_h (
    LineOfBusiness        VARCHAR(255)    NOT NULL,
    SeriesName            VARCHAR(255)    NOT NULL,
    PlanName              VARCHAR(255)    NOT NULL,
    RiderName             VARCHAR(255)    NOT NULL,
    RateBookLocationCode  VARCHAR(255),
    Description           VARCHAR(255),
    AnnualizedPremium     DECIMAL(18, 4),
    PRIMARY KEY (LineOfBusiness, SeriesName, PlanName, RiderName)
);



CREATE TABLE ProductPlan_GovernmentAgency (
    LineOfBusiness  VARCHAR(255)  NOT NULL,
    SeriesName      VARCHAR(255)  NOT NULL,
    PlanName        VARCHAR(255)  NOT NULL,
    AgencyID        VARCHAR(255)  NOT NULL,
    PRIMARY KEY (LineOfBusiness, SeriesName, PlanName, AgencyID)
);



CREATE TABLE ProductPlanGuidelines (
    PPGName         VARCHAR(255)  NOT NULL,
    LineOfBusiness  VARCHAR(255),
    SeriesName      VARCHAR(255),
    PlanName        VARCHAR(255),
    RiderName       VARCHAR(255),
    Description     VARCHAR(255),
    PRIMARY KEY (PPGName)
);



CREATE TABLE ProductSeriesGuideline (
    PSGName         VARCHAR(255)  NOT NULL,
    LineOfBusiness  VARCHAR(255),
    SeriesName      VARCHAR(255),
    Description     VARCHAR(255),
    PRIMARY KEY (PSGName)
);



CREATE TABLE RateTier (
    LineOfBusiness  VARCHAR(255)  NOT NULL,
    SeriesName      VARCHAR(255)  NOT NULL,
    PRIMARY KEY (LineOfBusiness, SeriesName)
);



CREATE TABLE RenewalQualifierRate (
    LineOfBusiness  VARCHAR(255)  NOT NULL,
    SeriesName      VARCHAR(255)  NOT NULL, 
    PRIMARY KEY (LineOfBusiness, SeriesName)
);



-- ======== Section: Customer ========

CREATE TABLE Customer (
    CustomerID         INT IDENTITY(1,1)  NOT NULL,
    CustLastName       VARCHAR(255),
    CustFirstName      VARCHAR(255),
    CustMiddleInitial  VARCHAR(255),
    CustSuffix         VARCHAR(255),
    CustDOB            DATE,
    CustSalutation     VARCHAR(255),
    CustEmailAddress   VARCHAR(255),
    Gender             VARCHAR(255),
    SSN_TIN            VARCHAR(255),
    SSNType            VARCHAR(255),
    CustomerLegacyID   VARCHAR(255),
    WithholdingCode    VARCHAR(255),
    PreferredLanguage  VARCHAR(255),
    StartDate          DATE,
    EndDate            DATE,
    PMR_N_Fields       VARCHAR(255),
    PMR_Y_Fields       VARCHAR(255),
    PRIMARY KEY (CustomerID)
);



CREATE TABLE CustomerAddress (
    CustomerID       INT           NOT NULL,
    CustAddress1     VARCHAR(255)  NOT NULL,
    CustAddress2     VARCHAR(255),
    CustCity         VARCHAR(255),
    CustState        VARCHAR(255),
    CustZip          VARCHAR(255),
    AnnualStartDate  DATE,
    AnnualEndDate    DATE,
    PMR_Z_Fields     VARCHAR(255),
    PRIMARY KEY (CustomerID, CustAddress1)
);



CREATE TABLE CustomerImage (
    DocumentID         VARCHAR(255)  NOT NULL,
    CustomerID         INT,
    ImageType          VARCHAR(255),
    ImageFileLocation  VARCHAR(255),
    DateReceived       DATE,
    PRIMARY KEY (DocumentID)
);



CREATE TABLE CustomerRelation (
    CustomerID          INT           NOT NULL,
    RelatedCustomerID   INT           NOT NULL,
    RelationToCustomer  VARCHAR(255),
    StartDate           DATE,
    EndDate             DATE,
    PRIMARY KEY (CustomerID, RelatedCustomerID)
);



CREATE TABLE CustomerAlias (
    CustomerID          INT           NOT NULL,
    AliasLastName       VARCHAR(255)  NOT NULL,
    AliasFirstName      VARCHAR(255)  NOT NULL,
    AliasMiddleInitial  VARCHAR(255)  NOT NULL,
    AliasSuffix         VARCHAR(255),
    AliasDOB            DATE          NOT NULL,
    AliasSalutation     VARCHAR(255),
    AliasEmailAddress   VARCHAR(255),
    Gender              VARCHAR(255),
    SSN_TIN             VARCHAR(255),
    SSNType             VARCHAR(255),
    PRIMARY KEY (CustomerID, AliasLastName, AliasFirstName, AliasMiddleInitial, AliasDOB)
);



-- ======== Section: Claim ========

CREATE TABLE FinancialInstitution (
    FIName      VARCHAR(255)  NOT NULL,
    FIAddress1  VARCHAR(255),
    FIAddress2  VARCHAR(255),
    FICity      VARCHAR(255),
    FIState     VARCHAR(255),
    FIZip       VARCHAR(255),
    FIPhone     VARCHAR(255),
    PRIMARY KEY (FIName)
);



CREATE TABLE Claim (
    ClaimNumber              VARCHAR(255)  NOT NULL,
    ClaimDate                DATE,
    SettlementDate           DATE,
    WellnessEligibilityDate  DATE,
    FIName                   VARCHAR(255),
    PRIMARY KEY (ClaimNumber)
);



CREATE TABLE ClaimNote (
    ClaimNumber     VARCHAR(255)  NOT NULL,
    ContractNumber  VARCHAR(255)  NOT NULL,
    LineOfBusiness  VARCHAR(255)  NOT NULL,
    SeriesName      VARCHAR(255)  NOT NULL,
    PlanName        VARCHAR(255)  NOT NULL,
    PRIMARY KEY (ClaimNumber, ContractNumber, LineOfBusiness, SeriesName, PlanName)
);



CREATE TABLE ClaimImage (
    DocumentID     VARCHAR(255)  NOT NULL,
    ClaimNumber    VARCHAR(255),
    DocumentClass  VARCHAR(255),
    ImageType      VARCHAR(255),
    DateReceived   DATE,
    ProcessedDate  DATE,
    PRIMARY KEY (DocumentID)
);



CREATE TABLE ClaimEvent (
    ClaimNumber  VARCHAR(255)  NOT NULL,
    PRIMARY KEY (ClaimNumber)
);



CREATE TABLE Claimant_Participant (
    ContractNumber         VARCHAR(255)  NOT NULL,
    ClaimNumber            VARCHAR(255)  NOT NULL,
    LineOfBusiness         VARCHAR(255)  NOT NULL,
    SeriesName             VARCHAR(255)  NOT NULL,
    PlanName               VARCHAR(255)  NOT NULL,
    CustomerID             INT           NOT NULL,
    ParticipantCustomerID  INT           NOT NULL,
    PRIMARY KEY (ContractNumber, ClaimNumber, LineOfBusiness, SeriesName, PlanName, CustomerID, ParticipantCustomerID)
);



CREATE TABLE ClaimantImage (
    DocumentID         VARCHAR(255)  NOT NULL,
    ContractNumber     VARCHAR(255),
    ClaimNumber        VARCHAR(255),
    LineOfBusiness     VARCHAR(255),
    SeriesName         VARCHAR(255),
    PlanName           VARCHAR(255),
    ImageFileLocation  VARCHAR(255),
    DateReceived       DATE,
    DatePending        DATE,
    PRIMARY KEY (DocumentID)
);



CREATE TABLE Coverage (
    CoverageID    VARCHAR(255)  NOT NULL,
    CoverageName  VARCHAR(255),
    PRIMARY KEY (CoverageID)
);



CREATE TABLE Coverage_Claim (
    CoverageID   VARCHAR(255)  NOT NULL,
    ClaimNumber  VARCHAR(255)  NOT NULL,
    PRIMARY KEY (CoverageID, ClaimNumber)
);



-- ======== Section: Associate ========

CREATE TABLE Associate_h (
    AssocLastName       VARCHAR(255)  NOT NULL,
    AssocFirstName      VARCHAR(255)  NOT NULL,
    AssocMiddleInitial  VARCHAR(255)  NOT NULL,
    AssocSuffix         VARCHAR(255),
    AssocDOB            DATE          NOT NULL,
    TenureDate          DATE,
    GeoCode             VARCHAR(255),
    PRIMARY KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB)
);



CREATE TABLE AssociateRole (
    Role         VARCHAR(255)  NOT NULL,
    Description  VARCHAR(255),
    PRIMARY KEY (Role)
);



CREATE TABLE Level (
    Level              VARCHAR(255)  NOT NULL,
    LevelName          VARCHAR(255),
    LevelAbbreviation  VARCHAR(255),
    PRIMARY KEY (Level)
);



CREATE TABLE State (
    StateCode  VARCHAR(255)  NOT NULL,
    StateName  VARCHAR(255),
    PRIMARY KEY (StateCode)
);



CREATE TABLE Territory (
    TerritoryName  VARCHAR(255)  NOT NULL,
    StartDate      DATE          NOT NULL,
    EndDate        DATE,
    PRIMARY KEY (TerritoryName, StartDate)
);



CREATE TABLE StateOperation (
    StateOperationName  VARCHAR(255)  NOT NULL,
    TerritoryName       VARCHAR(255),
    StartDate           DATE          NOT NULL,
    EndDate             DATE,
    PRIMARY KEY (StateOperationName, StartDate)
);



CREATE TABLE StateOperationDivision (
    StateOperationDivisionName  VARCHAR(255)  NOT NULL,
    StateOperationName          VARCHAR(255),
    TerritoryName               VARCHAR(255),
    StateCode                   VARCHAR(255),
    StartDate                   DATE          NOT NULL,
    EndDate                     DATE,
    PRIMARY KEY (StateOperationDivisionName, StartDate)
);



CREATE TABLE Region (
    RegionName                  VARCHAR(255)  NOT NULL,
    StateOperationDivisionName  VARCHAR(255),
    StateOperationName          VARCHAR(255),
    TerritoryName               VARCHAR(255),
    StateCode                   VARCHAR(255),
    StartDate                   DATE          NOT NULL,
    EndDate                     DATE,
    GeoCode                     VARCHAR(255),
    PRIMARY KEY (RegionName, StartDate)
);



CREATE TABLE District (
    DistrictName                VARCHAR(255)  NOT NULL,
    RegionName                  VARCHAR(255),
    StateOperationDivisionName  VARCHAR(255),
    StateOperationName          VARCHAR(255),
    TerritoryName               VARCHAR(255),
    StateCode                   VARCHAR(255),
    StartDate                   DATE          NOT NULL,
    EndDate                     DATE,
    GeoCode                     VARCHAR(255),
    PRIMARY KEY (DistrictName, StartDate)
);



CREATE TABLE ManagerContract (
    SitCode                     VARCHAR(255)  NOT NULL,
    CompanyCode                 VARCHAR(255)  NOT NULL,
    WritingNumber               VARCHAR(255)  NOT NULL,
    Level                       VARCHAR(255)  NOT NULL,
    IssueDate                   DATE          NOT NULL,
    ContractType                VARCHAR(255),
    ContractSignDate            DATE,
    ContractProcessDate         DATE,
    ParentSitCode               VARCHAR(255),
    ParentCompanyCode           VARCHAR(255),
    ParentWritingNumber         VARCHAR(255),
    ParentLevel                 VARCHAR(255),
    ParentIssueDate             DATE,
    CommissionCode              VARCHAR(255),
    Role                        VARCHAR(255),
    TerritoryName               VARCHAR(255),
    StateOperationName          VARCHAR(255),
    StateOperationDivisionName  VARCHAR(255),
    StateCode                   VARCHAR(255),
    RegionName                  VARCHAR(255),
    DistrictName                VARCHAR(255),
    StartDate                   DATE,
    EndDate                     DATE,
    AssocLastName               VARCHAR(255),
    AssocFirstName              VARCHAR(255),
    AssocMiddleInitial          VARCHAR(255),
    AssocSuffix                 VARCHAR(255),
    AssocDOB                    DATE,
    PRIMARY KEY (SitCode, CompanyCode, WritingNumber, Level, IssueDate)
);



CREATE TABLE Account_Associate (
    SitCode           VARCHAR(255)  NOT NULL,
    CompanyCode       VARCHAR(255)  NOT NULL,
    WritingNumber     VARCHAR(255)  NOT NULL,
    AccountName       VARCHAR(255)  NOT NULL,
    AccountName2      VARCHAR(255)  NOT NULL,
    LocationAddress1  VARCHAR(255)  NOT NULL,
    LocationAddress2  VARCHAR(255)  NOT NULL,
    LocationCity      VARCHAR(255)  NOT NULL,
    LocationState     VARCHAR(255)  NOT NULL,
    LocationZip       VARCHAR(255)  NOT NULL,
    Level             VARCHAR(255)  NOT NULL,
    IssueDate         DATE          NOT NULL,
    StartDate         DATE,
    Role              VARCHAR(255)  NOT NULL,
    StopDate          DATE,
    PRIMARY KEY (SitCode, CompanyCode, WritingNumber, AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, Level, IssueDate, Role)
);



CREATE TABLE AssociateService (
    Role              VARCHAR(255)  NOT NULL,
    SitCode           VARCHAR(255)  NOT NULL,
    CompanyCode       VARCHAR(255)  NOT NULL,
    WritingNumber     VARCHAR(255)  NOT NULL,
    AccountName       VARCHAR(255)  NOT NULL,
    AccountName2      VARCHAR(255)  NOT NULL,
    LocationAddress1  VARCHAR(255)  NOT NULL,
    LocationAddress2  VARCHAR(255)  NOT NULL,
    LocationCity      VARCHAR(255)  NOT NULL,
    LocationState     VARCHAR(255)  NOT NULL,
    LocationZip       VARCHAR(255)  NOT NULL,
    Level             VARCHAR(255)  NOT NULL,
    IssueDate         DATE          NOT NULL,
    StartDate         DATE          NOT NULL,
    LastServiceDate   DATE,
    ServiceType       VARCHAR(255),
    PRIMARY KEY (Role, SitCode, CompanyCode, WritingNumber, AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, Level, IssueDate, StartDate)
);



CREATE TABLE Assoc_DBAs (
    DBAName              VARCHAR(255)  NOT NULL,
    AssocLastName        VARCHAR(255),
    AssocFirstName       VARCHAR(255),
    AssocMiddleInitial   VARCHAR(255),
    AssocSuffix          VARCHAR(255),
    AssocDOB             DATE,
    DBA_TIN              VARCHAR(255),
    AssocPhone           VARCHAR(255),
    ConsolAssocID        VARCHAR(255),
    CorpEmailAddress     VARCHAR(255),
    AssocAddress1        VARCHAR(255),
    AssocAddress2        VARCHAR(255),
    AssocCity            VARCHAR(255),
    AssocState           VARCHAR(255),
    AssocZip             VARCHAR(255),
    Description          VARCHAR(255),
    StartDate            DATE,
    NationalInsuranceID  VARCHAR(255),
    PRIMARY KEY (DBAName)
);



CREATE TABLE WritingNumber (
    CompanyCode           VARCHAR(255)  NOT NULL,
    WritingNumber         VARCHAR(255)  NOT NULL,
    IssueDate             DATE          NOT NULL,
    Status                VARCHAR(255),
    VestedFlag            VARCHAR(255),
    TerminationDate       DATE,
    ReinstatementDate     DATE,
    NoPayRateNumerator    FLOAT,
    NoPayRateDenominator  FLOAT,
    DBAName               VARCHAR(255),
    AssocLastName         VARCHAR(255),
    AssocFirstName        VARCHAR(255),
    AssocMiddleInitial    VARCHAR(255),
    AssocSuffix           VARCHAR(255),
    AssocDOB              DATE,
    Level                 VARCHAR(255),
    PRIMARY KEY (CompanyCode, WritingNumber, IssueDate)
);



CREATE TABLE StateRole (
    Role         VARCHAR(255)  NOT NULL,
    Description  VARCHAR(255),
    PRIMARY KEY (Role)
);



CREATE TABLE StateCoordinators (
    StateOperationDivisionName  VARCHAR(255)  NOT NULL,
    Role                        VARCHAR(255)  NOT NULL,
    TerritoryName               VARCHAR(255)  NOT NULL,
    StateOperationName          VARCHAR(255)  NOT NULL,
    StateCode                   VARCHAR(255)  NOT NULL,
    Level                       VARCHAR(255)  NOT NULL,
    StartDate                   DATE          NOT NULL,
    AssocLastName               VARCHAR(255)  NOT NULL,
    AssocFirstName              VARCHAR(255)  NOT NULL,
    AssocMiddleInitial          VARCHAR(255)  NOT NULL,
    AssocSuffix                 VARCHAR(255),
    AssocDOB                    DATE          NOT NULL,
    EndDate                     DATE,
    PRIMARY KEY (StateOperationDivisionName, Role, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB)
);



CREATE TABLE RegionRole (
    Role         VARCHAR(255)  NOT NULL,
    Description  VARCHAR(255),
    PRIMARY KEY (Role)
);



CREATE TABLE RegionalCoordinators (
    RegionName                  VARCHAR(255)  NOT NULL,
    StateOperationDivisionName  VARCHAR(255)  NOT NULL,
    Role                        VARCHAR(255)  NOT NULL,
    TerritoryName               VARCHAR(255)  NOT NULL,
    StateOperationName          VARCHAR(255)  NOT NULL,
    StateCode                   VARCHAR(255)  NOT NULL,
    Level                       VARCHAR(255)  NOT NULL,
    StartDate                   DATE          NOT NULL,
    AssocLastName               VARCHAR(255)  NOT NULL,
    AssocFirstName              VARCHAR(255)  NOT NULL,
    AssocMiddleInitial          VARCHAR(255)  NOT NULL,
    AssocSuffix                 VARCHAR(255),
    AssocDOB                    DATE          NOT NULL,
    EndDate                     DATE,
    PRIMARY KEY (RegionName, StateOperationDivisionName, Role, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB)
);



CREATE TABLE DistrictRole (
    Role         VARCHAR(255)  NOT NULL,
    Description  VARCHAR(255),
    PRIMARY KEY (Role)
);



CREATE TABLE DistrictCoordinators (
    DistrictName                VARCHAR(255)  NOT NULL,
    RegionName                  VARCHAR(255)  NOT NULL,
    Role                        VARCHAR(255)  NOT NULL,
    StateOperationDivisionName  VARCHAR(255)  NOT NULL,
    TerritoryName               VARCHAR(255)  NOT NULL,
    StateOperationName          VARCHAR(255)  NOT NULL,
    StateCode                   VARCHAR(255)  NOT NULL,
    Level                       VARCHAR(255)  NOT NULL,
    StartDate                   DATE          NOT NULL,
    AssocLastName               VARCHAR(255)  NOT NULL,
    AssocFirstName              VARCHAR(255)  NOT NULL,
    AssocMiddleInitial          VARCHAR(255)  NOT NULL,
    AssocSuffix                 VARCHAR(255),
    AssocDOB                    DATE          NOT NULL,
    EndDate                     DATE,
    PRIMARY KEY (DistrictName, RegionName, Role, StateOperationDivisionName, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB)
);



CREATE TABLE ASC (
    DistrictName                VARCHAR(255)  NOT NULL,
    RegionName                  VARCHAR(255)  NOT NULL,
    StateOperationDivisionName  VARCHAR(255)  NOT NULL,
    TerritoryName               VARCHAR(255)  NOT NULL,
    StateOperationName          VARCHAR(255)  NOT NULL,
    StateCode                   VARCHAR(255)  NOT NULL,
    Level                       VARCHAR(255)  NOT NULL,
    StartDate                   DATE          NOT NULL,
    AssocLastName               VARCHAR(255)  NOT NULL,
    AssocFirstName              VARCHAR(255)  NOT NULL,
    AssocMiddleInitial          VARCHAR(255)  NOT NULL,
    AssocSuffix                 VARCHAR(255),
    AssocDOB                    DATE          NOT NULL,
    EndDate                     DATE,
    PRIMARY KEY (DistrictName, RegionName, StateOperationDivisionName, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB)
);



CREATE TABLE GovernmentAgency (
    AgencyID             VARCHAR(255)  NOT NULL,
    Name                 VARCHAR(255),
    Address1             VARCHAR(255),
    Address2             VARCHAR(255),
    City                 VARCHAR(255),
    State                VARCHAR(255),
    ZipCode              VARCHAR(255),
    Phone                VARCHAR(255),
    ContactName          VARCHAR(255),
    ContactEmailAddress  VARCHAR(255),
    PRIMARY KEY (AgencyID)
);



CREATE TABLE License (
    LicenseState    VARCHAR(255)  NOT NULL,
    LicenseNumber   VARCHAR(255)  NOT NULL,
    AgencyID        VARCHAR(255),
    LineOfBusiness  VARCHAR(255),
    IssueDate       DATE,
    ExpirationDate  DATE,
    PRIMARY KEY (LicenseState, LicenseNumber)
);



CREATE TABLE License_WritingNumber (
    LicenseState   VARCHAR(255)  NOT NULL,
    LicenseNumber  VARCHAR(255)  NOT NULL,
    CompanyCode    VARCHAR(255)  NOT NULL,
    WritingNumber  VARCHAR(255)  NOT NULL,
    IssueDate      DATE          NOT NULL,
    PRIMARY KEY (LicenseState, LicenseNumber, CompanyCode, WritingNumber, IssueDate)
);



CREATE TABLE GovAgencyDefinition (
    AgencyID    VARCHAR(255)  NOT NULL,
    Definition  VARCHAR(255),
    PRIMARY KEY (AgencyID)
);



CREATE TABLE GeoCode (
    GeoCode  VARCHAR(255)  NOT NULL,
    PRIMARY KEY (GeoCode)
);



CREATE TABLE AssocRelation (
    RelationType          VARCHAR(255)  NOT NULL,
    RelationTypeDate      DATE          NOT NULL,
    AssocLastName         VARCHAR(255)  NOT NULL,
    AssocFirstName        VARCHAR(255)  NOT NULL,
    AssocMiddleInitial    VARCHAR(255)  NOT NULL,
    AssocSuffix           VARCHAR(255),
    AssocDOB              DATE          NOT NULL,
    RelLastName           VARCHAR(255)  NOT NULL,
    RelFirstName          VARCHAR(255)  NOT NULL,
    RelMiddleInitial      VARCHAR(255)  NOT NULL,
    RelSuffix             VARCHAR(255),
    RelDOB                DATE          NOT NULL,
    RelationTypeStopDate  DATE,
    PRIMARY KEY (RelationType, RelationTypeDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB, RelLastName, RelFirstName, RelMiddleInitial, RelDOB)
);



CREATE TABLE Material (
    MaterialName  VARCHAR(255)  NOT NULL,
    Description   VARCHAR(255),
    PRIMARY KEY (MaterialName)
);



CREATE TABLE AssocMaterial (
    AssocLastName       VARCHAR(255)  NOT NULL,
    AssocFirstName      VARCHAR(255)  NOT NULL,
    AssocMiddleInitial  VARCHAR(255)  NOT NULL,
    AssocSuffix         VARCHAR(255),
    AssocDOB            DATE          NOT NULL,
    MaterialName        VARCHAR(255)  NOT NULL,
    PRIMARY KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB, MaterialName)
);



CREATE TABLE Prospect (
    ProspectName        VARCHAR(255)  NOT NULL,
    ProspectAddress1    VARCHAR(255)  NOT NULL,
    ProspectAddress2    VARCHAR(255)  NOT NULL,
    ProspectCity        VARCHAR(255)  NOT NULL,
    ProspectState       VARCHAR(255)  NOT NULL,
    ProspectZip         VARCHAR(255)  NOT NULL,
    AccountName         VARCHAR(255),
    AccountName2        VARCHAR(255),
    LocationAddress1    VARCHAR(255),
    LocationAddress2    VARCHAR(255),
    LocationCity        VARCHAR(255),
    LocationState       VARCHAR(255),
    LocationZip         VARCHAR(255),
    CompanyCode         VARCHAR(255),
    ProspectPhone       VARCHAR(255),
    ContactDate         DATE,
    AssocLastName       VARCHAR(255),
    AssocFirstName      VARCHAR(255),
    AssocMiddleInitial  VARCHAR(255),
    AssocSuffix         VARCHAR(255),
    AssocDOB            DATE,
    PRIMARY KEY (ProspectName, ProspectAddress1, ProspectAddress2, ProspectCity, ProspectState, ProspectZip)
);



CREATE TABLE ProspectItem (
    ProspectName      VARCHAR(255)  NOT NULL,
    ProspectAddress1  VARCHAR(255)  NOT NULL,
    ProspectAddress2  VARCHAR(255)  NOT NULL,
    ProspectCity      VARCHAR(255)  NOT NULL,
    ProspectState     VARCHAR(255)  NOT NULL,
    ProspectZip       VARCHAR(255)  NOT NULL,
    ItemName          VARCHAR(255)  NOT NULL,
    Description       VARCHAR(255),
    PRIMARY KEY (ProspectName, ProspectAddress1, ProspectAddress2, ProspectCity, ProspectState, ProspectZip, ItemName)
);



CREATE TABLE StateAssistant (
    Role                        VARCHAR(255)  NOT NULL,
    StateOperationDivisionName  VARCHAR(255)  NOT NULL,
    AdminName                   VARCHAR(255),
    TerritoryName               VARCHAR(255)  NOT NULL,
    StateOperationName          VARCHAR(255)  NOT NULL,
    StateCode                   VARCHAR(255)  NOT NULL,
    Level                       VARCHAR(255)  NOT NULL,
    StartDate                   DATE          NOT NULL,
    AssocLastName               VARCHAR(255)  NOT NULL,
    AssocFirstName              VARCHAR(255)  NOT NULL,
    AssocMiddleInitial          VARCHAR(255)  NOT NULL,
    AssocSuffix                 VARCHAR(255),
    AssocDOB                    DATE          NOT NULL,
    PhoneNumber                 VARCHAR(255),
    EmailAddress                VARCHAR(255),
    PRIMARY KEY (Role, StateOperationDivisionName, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB)
);



CREATE TABLE RegionAssistant (
    Role                        VARCHAR(255)  NOT NULL,
    RegionName                  VARCHAR(255)  NOT NULL,
    AdminName                   VARCHAR(255),
    StateOperationDivisionName  VARCHAR(255)  NOT NULL,
    TerritoryName               VARCHAR(255)  NOT NULL,
    StateOperationName          VARCHAR(255)  NOT NULL,
    StateCode                   VARCHAR(255)  NOT NULL,
    Level                       VARCHAR(255)  NOT NULL,
    StartDate                   DATE          NOT NULL,
    AssocLastName               VARCHAR(255)  NOT NULL,
    AssocFirstName              VARCHAR(255)  NOT NULL,
    AssocMiddleInitial          VARCHAR(255)  NOT NULL,
    AssocSuffix                 VARCHAR(255),
    AssocDOB                    DATE          NOT NULL,
    PhoneNumber                 VARCHAR(255),
    EmailAddress                VARCHAR(255),
    PRIMARY KEY (Role, RegionName, StateOperationDivisionName, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB)
);



CREATE TABLE DistrictAssistant (
    Role                        VARCHAR(255)  NOT NULL,
    DistrictName                VARCHAR(255)  NOT NULL,
    RegionName                  VARCHAR(255)  NOT NULL,
    AdminName                   VARCHAR(255),
    StateOperationDivisionName  VARCHAR(255)  NOT NULL,
    TerritoryName               VARCHAR(255)  NOT NULL,
    StateOperationName          VARCHAR(255)  NOT NULL,
    StateCode                   VARCHAR(255)  NOT NULL,
    Level                       VARCHAR(255)  NOT NULL,
    StartDate                   DATE          NOT NULL,
    AssocLastName               VARCHAR(255)  NOT NULL,
    AssocFirstName              VARCHAR(255)  NOT NULL,
    AssocMiddleInitial          VARCHAR(255)  NOT NULL,
    AssocSuffix                 VARCHAR(255),
    AssocDOB                    DATE          NOT NULL,
    PhoneNumber                 VARCHAR(255),
    EmailAddress                VARCHAR(255),
    PRIMARY KEY (Role, DistrictName, RegionName, StateOperationDivisionName, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB)
);



CREATE TABLE Employee (
    EmployeeID        VARCHAR(255)  NOT NULL,
    EmpLastName       VARCHAR(255),
    EmpFirstName      VARCHAR(255),
    EmpMiddleInitial  VARCHAR(255),
    EmpAddress1       VARCHAR(255),
    EmpAddress2       VARCHAR(255),
    EmpCity           VARCHAR(255),
    EmpState          VARCHAR(255),
    EmpZip            VARCHAR(255),
    PRIMARY KEY (EmployeeID)
);



CREATE TABLE TerritoryCoordinator (
    TerritoryName  VARCHAR(255)  NOT NULL,
    EmployeeID     VARCHAR(255)  NOT NULL,
    StartDate      DATE          NOT NULL,
    Level          VARCHAR(255),
    EndDate        DATE,
    PRIMARY KEY (TerritoryName, EmployeeID, StartDate)
);



CREATE TABLE PhoneType (
    PhoneType    VARCHAR(255)  NOT NULL,
    Description  VARCHAR(255),
    PRIMARY KEY (PhoneType)
);



CREATE TABLE AssocPhone (
    PhoneType           VARCHAR(255)  NOT NULL,
    AssocLastName       VARCHAR(255)  NOT NULL,
    AssocFirstName      VARCHAR(255)  NOT NULL,
    AssocMiddleInitial  VARCHAR(255)  NOT NULL,
    AssocSuffix         VARCHAR(255),
    AssocDOB            DATE          NOT NULL,
    PhoneNumber         VARCHAR(255),
    PRIMARY KEY (PhoneType, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB)
);



CREATE TABLE County (
    CountyCode  VARCHAR(255)  NOT NULL,
    StateCode   VARCHAR(255),
    CountyName  VARCHAR(255),
    PRIMARY KEY (CountyCode)
);



CREATE TABLE CountyZipCode (
    CountryCode  VARCHAR(255)  NOT NULL,
    ZipCode      VARCHAR(255)  NOT NULL,
    StateCode    VARCHAR(255),
    PRIMARY KEY (CountryCode, ZipCode)
);



CREATE TABLE Region_ZipCode (
    RegionName  VARCHAR(255)  NOT NULL,
    StateCode   VARCHAR(255)  NOT NULL,
    ZipCode     VARCHAR(255)  NOT NULL,
    StartDate   DATE          NOT NULL,
    PRIMARY KEY (RegionName, StateCode, ZipCode, StartDate)
);



CREATE TABLE CoordPositionProdChain (
    TerritoryName               VARCHAR(255)  NOT NULL,
    StateOperationName          VARCHAR(255)  NOT NULL,
    StateOperationDivisionName  VARCHAR(255)  NOT NULL,
    RegionName                  VARCHAR(255)  NOT NULL,
    DistrictName                VARCHAR(255)  NOT NULL,
    StateCode                   VARCHAR(255)  NOT NULL,
    StartDate                   DATE          NOT NULL,
    EndDate                     DATE,
    PRIMARY KEY (TerritoryName, StateOperationName, StateOperationDivisionName, RegionName, DistrictName, StateCode, StartDate)
);



CREATE TABLE CoordPosition_ProductionAsset (
    ContractNumber                   VARCHAR(255)  NOT NULL,
    RiderName                        VARCHAR(255)  NOT NULL,
    TerritoryName                    VARCHAR(255)  NOT NULL,
    StateOperationName               VARCHAR(255)  NOT NULL,
    StateOperationDivisionName       VARCHAR(255)  NOT NULL,
    DistrictName                     VARCHAR(255)  NOT NULL,
    RegionName                       VARCHAR(255)  NOT NULL,
    LineOfBusiness                   VARCHAR(255)  NOT NULL,
    SeriesName                       VARCHAR(255)  NOT NULL,
    StateCode                        VARCHAR(255)  NOT NULL,
    PlanName                         VARCHAR(255)  NOT NULL,
    PremiumCode                      VARCHAR(255)  NOT NULL,
    StartDate                        DATE          NOT NULL,
    ProductionCreditSplitPercentage  FLOAT,
    PRIMARY KEY (ContractNumber, RiderName, TerritoryName, StateOperationName, StateOperationDivisionName, DistrictName, RegionName, LineOfBusiness, SeriesName, StateCode, PlanName, PremiumCode, StartDate)
);



CREATE TABLE Contest (
    ContestName  VARCHAR(255)  NOT NULL,
    StartDate    DATE,
    Prize        VARCHAR(255),
    PrizeAmount  VARCHAR(255),
    EndDate      DATE,
    PRIMARY KEY (ContestName)
);



CREATE TABLE ContestCriteria (
    ContestName  VARCHAR(255)  NOT NULL,
    StartDate    DATE          NOT NULL,
    Criteria     VARCHAR(255),
    Threshold    VARCHAR(255),
    PRIMARY KEY (ContestName, StartDate)
);



CREATE TABLE Territory_Contest (
    TerritoryName     VARCHAR(255)  NOT NULL,
    ContestName       VARCHAR(255)  NOT NULL,
    ContestStartDate  DATE          NOT NULL,
    PRIMARY KEY (TerritoryName, ContestName, ContestStartDate)
);



CREATE TABLE StateOpDiv_Contest (
    StateOperationDivisionName  VARCHAR(255)  NOT NULL,
    ContestName                 VARCHAR(255)  NOT NULL,
    ContestStartDate            DATE          NOT NULL,
    PRIMARY KEY (StateOperationDivisionName, ContestName, ContestStartDate)
);



CREATE TABLE Regional_Contest (
    RegionName        VARCHAR(255)  NOT NULL,
    ContestName       VARCHAR(255)  NOT NULL,
    ContestStartDate  DATE          NOT NULL,
    PRIMARY KEY (RegionName, ContestName, ContestStartDate)
);



CREATE TABLE District_Contest (
    DistrictName      VARCHAR(255)  NOT NULL,
    ContestName       VARCHAR(255)  NOT NULL,
    ContestStartDate  DATE          NOT NULL,
    PRIMARY KEY (DistrictName, ContestName, ContestStartDate)
);



CREATE TABLE Assoc_Contest (
    AssocLastName       VARCHAR(255)  NOT NULL,
    AssocFirstName      VARCHAR(255)  NOT NULL,
    ContestName         VARCHAR(255)  NOT NULL,
    ContestStartDate    DATE          NOT NULL,
    AssocMiddleInitial  VARCHAR(255)  NOT NULL,
    AssocSuffix         VARCHAR(255),
    AssocDOB            DATE          NOT NULL,
    PRIMARY KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB, ContestName, ContestStartDate)
);



-- ======== Section: Health ========

CREATE TABLE PatientHealthSurvey (
    SurveyID            INT IDENTITY(1,1)  NOT NULL,
    CustomerID          INT                NOT NULL,
    SurveyDate          DATE,
    SmokingStatus       VARCHAR(20),
    AlcoholConsumption  VARCHAR(20), 
    DietQuality         VARCHAR(20),
    ExerciseFrequency   DECIMAL(4,1),
    StressLevel         VARCHAR(20),
    SleepHours          DECIMAL(4,2),
    Notes               NVARCHAR(2000),
    CreatedAt           DATETIME2(3)       DEFAULT SYSDATETIME(),
    UpdatedAt           DATETIME2(3)       DEFAULT SYSDATETIME(),
    PRIMARY KEY (SurveyID)
);



CREATE TABLE ChronicDiseaseRecord (
    DiseaseRecordID    INT IDENTITY(1,1)  NOT NULL,
    CustomerID         INT                NOT NULL,
    DiseaseType        VARCHAR(60),
    DiagnosisDate      DATE,
    SeverityLevel      VARCHAR(20),
    TreatmentInvolved  NVARCHAR(500),
    SourceSystem       VARCHAR(60),
    CreatedAt          DATETIME2(3)       NOT NULL DEFAULT SYSDATETIME(),
    PRIMARY KEY (DiseaseRecordID)
);



CREATE TABLE Disease_Claim (
    DiseaseRecordID  INT IDENTITY(1,1)  NOT NULL,
    ClaimNumber      VARCHAR(255)       NOT NULL,
    EvidenceType     VARCHAR(30),
    PRIMARY KEY (DiseaseRecordID, ClaimNumber)
);



-- -----------------------------------------------------
-- Part 2: ALTER TABLE ... ADD CONSTRAINT (Foreign Keys)
-- -----------------------------------------------------

-- ======== Section: Payments ========

ALTER TABLE Invoice
    ADD CONSTRAINT fk_invoice_billing_acct FOREIGN KEY (BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip) REFERENCES BillingAccount_h(BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip),
        CONSTRAINT fk_invoice_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID);

ALTER TABLE InvoiceDetail
    ADD CONSTRAINT fk_invoicedetail_invoice FOREIGN KEY (InvoiceNumber) REFERENCES Invoice(InvoiceNumber),
        CONSTRAINT fk_invoicedetail_billing_acct FOREIGN KEY (BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip) REFERENCES BillingAccount_h(BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip),
        CONSTRAINT fk_invoicedetail_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber),
        CONSTRAINT fk_invoicedetail_productplan FOREIGN KEY (LineOfBusiness, SeriesName, PlanName) REFERENCES ProductPlan_h(LineOfBusiness, SeriesName, PlanName);

ALTER TABLE InvoiceDetailActivity
    ADD CONSTRAINT fk_activity_invoicedetail FOREIGN KEY (InvoiceNumber, InvoiceLineNumber) REFERENCES InvoiceDetail(InvoiceNumber, InvoiceLineNumber),
        CONSTRAINT fk_activity_billing_acct FOREIGN KEY (BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip) REFERENCES BillingAccount_h(BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip);

ALTER TABLE InvoiceGrouping
    ADD CONSTRAINT fk_grouping_invoicedetail FOREIGN KEY (InvoiceNumber, InvoiceLineNumber) REFERENCES InvoiceDetail(InvoiceNumber, InvoiceLineNumber),
        CONSTRAINT fk_grouping_acct_billingacct FOREIGN KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode, BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip, StartDate) REFERENCES Account_BillingAccount(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode, BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip, StartDate);

ALTER TABLE BillingAccount_Remittance
    ADD CONSTRAINT fk_baremit_billing_acct FOREIGN KEY (BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip) REFERENCES BillingAccount_h(BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip),
        CONSTRAINT fk_baremit_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber);
ALTER TABLE Remittance
    ADD CONSTRAINT fk_remittance_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber),
        CONSTRAINT fk_remittance_fi FOREIGN KEY (FIName) REFERENCES FinancialInstitution(FIName),
        CONSTRAINT fk_remittance_productplan FOREIGN KEY (LineOfBusiness, SeriesName, PlanName) REFERENCES ProductPlan_h(LineOfBusiness, SeriesName, PlanName),
        CONSTRAINT fk_remittance_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID);

-- ======== Section: Group Master / Flex Account ========

ALTER TABLE Account_h
    ADD CONSTRAINT fk_account_companycode FOREIGN KEY (CompanyCode) REFERENCES CompanyCode(CompanyCode);

ALTER TABLE AccountRelation
    ADD CONSTRAINT fk_relation_account FOREIGN KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode) REFERENCES Account_h(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode),
        CONSTRAINT fk_relation_master_account FOREIGN KEY (MasterAcctName, MasterAcctName2, MasterAcctAddress1, MasterAcctAddress2, MasterAcctCity, MasterAcctState, MasterAcctZip, CompanyCode) REFERENCES Account_h(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode);

ALTER TABLE AccountEligibility
    ADD CONSTRAINT fk_eligibility_account FOREIGN KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode) REFERENCES Account_h(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode);

ALTER TABLE Account_Member
    ADD CONSTRAINT fk_member_account FOREIGN KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode) REFERENCES Account_h(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode),
        CONSTRAINT fk_member_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID);

ALTER TABLE Acct_AcctAdmin
    ADD CONSTRAINT fk_adminlink_account FOREIGN KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode) REFERENCES Account_h(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode),
        CONSTRAINT fk_adminlink_admin FOREIGN KEY (EmailAddress) REFERENCES AcctAdmin(EmailAddress),
        CONSTRAINT fk_adminlink_role FOREIGN KEY (AdminRole) REFERENCES AdminRole(AdminRole);

ALTER TABLE Account_BillingAccount
    ADD CONSTRAINT fk_acctbill_account FOREIGN KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode) REFERENCES Account_h(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode),
        CONSTRAINT fk_acctbill_billingacct FOREIGN KEY (BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip) REFERENCES BillingAccount_h(BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip);

ALTER TABLE Account_Product
    ADD CONSTRAINT fk_acctprod_product FOREIGN KEY (LineOfBusiness) REFERENCES Product_h(LineOfBusiness),
        CONSTRAINT fk_acctprod_account FOREIGN KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode) REFERENCES Account_h(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode);

ALTER TABLE AccountLegacyAlias
    ADD CONSTRAINT fk_alias_account FOREIGN KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode) REFERENCES Account_h(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode);

ALTER TABLE LegacyPolicy_Account
    ADD CONSTRAINT fk_legpolicy_alias FOREIGN KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, AliasSource, AliasID, CompanyCode) REFERENCES AccountLegacyAlias(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, AliasSource, AliasID, CompanyCode),
        CONSTRAINT fk_legpolicy_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber);

ALTER TABLE BillingAccount_h
    ADD CONSTRAINT fk_billingacct_geocode FOREIGN KEY (GeoCode) REFERENCES GeoCode(GeoCode),
        CONSTRAINT fk_billingacct_territory FOREIGN KEY (TerritoryName, StartDate) REFERENCES Territory(TerritoryName, StartDate),
        CONSTRAINT fk_billingacct_stateop FOREIGN KEY (StateOperationName, StartDate) REFERENCES StateOperation(StateOperationName, StartDate),
        CONSTRAINT fk_billingacct_stateopdiv FOREIGN KEY (StateOperationDivisionName, StartDate) REFERENCES StateOperationDivision(StateOperationDivisionName, StartDate),
        CONSTRAINT fk_billingacct_state FOREIGN KEY (StateCode) REFERENCES State(StateCode),
        CONSTRAINT fk_billingacct_region FOREIGN KEY (RegionName, StartDate) REFERENCES Region(RegionName, StartDate);

ALTER TABLE BillingAccountEligibility
    ADD CONSTRAINT fk_billingelig_billingacct FOREIGN KEY (BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip) REFERENCES BillingAccount_h(BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip);

ALTER TABLE BAcct_BAcctAdmin
    ADD CONSTRAINT fk_badminlink_billingacct FOREIGN KEY (BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip) REFERENCES BillingAccount_h(BAcctName, BAcctName2, BillingAddress1, BillingAddress2, BillingCity, BillingState, BillingZip),
        CONSTRAINT fk_badminlink_admin FOREIGN KEY (EmailAddress) REFERENCES BAcctAdmin(EmailAddress),
        CONSTRAINT fk_badminlink_role FOREIGN KEY (AdminRole) REFERENCES AdminRole(AdminRole);

-- ======== Section: Flex Agreements ========

ALTER TABLE Contract_h
    ADD CONSTRAINT fk_contract_productplan FOREIGN KEY (LineOfBusiness, SeriesName, PlanName) REFERENCES ProductPlan_h(LineOfBusiness, SeriesName, PlanName),
        CONSTRAINT fk_contract_account FOREIGN KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode) REFERENCES Account_h(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode),
        CONSTRAINT fk_contract_companycode FOREIGN KEY (CompanyCode) REFERENCES CompanyCode(CompanyCode);

ALTER TABLE Contract_PayAdvance
    ADD CONSTRAINT fk_payadvance_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber);

ALTER TABLE FLEXAgreement
    ADD CONSTRAINT fk_flex_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber);

ALTER TABLE ContractUnderwriting
    ADD CONSTRAINT fk_underwriting_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber);

ALTER TABLE UnderWritingImage
    ADD CONSTRAINT fk_uwimage_underwriting FOREIGN KEY (Underwriter, ContractNumber, LineOfBusiness, SeriesName, PlanName) REFERENCES ContractUnderwriting(Underwriter, ContractNumber, LineOfBusiness, SeriesName, PlanName);

ALTER TABLE LifePolicy
    ADD CONSTRAINT fk_lifepolicy_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber);

ALTER TABLE LifePolicyEvent
    ADD CONSTRAINT fk_lifeevent_lifepolicy FOREIGN KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName) REFERENCES LifePolicy(ContractNumber, LineOfBusiness, SeriesName, PlanName);

ALTER TABLE AHPolicy
    ADD CONSTRAINT fk_ahpolicy_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber);

ALTER TABLE AHPolicyEvent
    ADD CONSTRAINT fk_ahevent_ahpolicy FOREIGN KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName) REFERENCES AHPolicy(ContractNumber, LineOfBusiness, SeriesName, PlanName);

ALTER TABLE ContractingPartyInRole
    ADD CONSTRAINT fk_partyrole_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber),
        CONSTRAINT fk_partyrole_role FOREIGN KEY (Role) REFERENCES ContractingPartyRole(Role),
        CONSTRAINT fk_partyrole_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID);

ALTER TABLE ContractBenefit
    ADD CONSTRAINT fk_benefit_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber),
        CONSTRAINT fk_benefit_productrider FOREIGN KEY (LineOfBusiness, SeriesName, PlanName, RiderName) REFERENCES ProductRider_h(LineOfBusiness, SeriesName, PlanName, RiderName);

ALTER TABLE AHBenefit
    ADD CONSTRAINT fk_ahbenefit_benefit FOREIGN KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName) REFERENCES ContractBenefit(ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName);

ALTER TABLE LifeBenefit
    ADD CONSTRAINT fk_lifebenefit_benefit FOREIGN KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName) REFERENCES ContractBenefit(ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName);

ALTER TABLE LifeFinancial
    ADD CONSTRAINT fk_lifefinancial_benefit FOREIGN KEY (ContractNumber, SeriesName, LineOfBusiness, PlanName, RiderName) REFERENCES LifeBenefit(ContractNumber, SeriesName, LineOfBusiness, PlanName, RiderName);

ALTER TABLE ContractPremium
    ADD CONSTRAINT fk_premium_benefit FOREIGN KEY (ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName) REFERENCES ContractBenefit(ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName);

ALTER TABLE Premium_MgmtContract
    ADD CONSTRAINT fk_premmgmt_premium FOREIGN KEY (PremiumCode, ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName) REFERENCES ContractPremium(PremiumCode, ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName),
        CONSTRAINT fk_premmgmt_mgmtcontract FOREIGN KEY (SitCode, CompanyCode, WritingNumber, Level, IssueDate) REFERENCES ManagerContract(SitCode, CompanyCode, WritingNumber, Level, IssueDate);

ALTER TABLE AHPremium
    ADD CONSTRAINT fk_ahpremium_premium FOREIGN KEY (PremiumCode, ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName) REFERENCES ContractPremium(PremiumCode, ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName);

ALTER TABLE LifePremium
    ADD CONSTRAINT fk_lifeprem_premium FOREIGN KEY (PremiumCode, ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName) REFERENCES ContractPremium(PremiumCode, ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName);

ALTER TABLE BenefitForBenefitingParty
    ADD CONSTRAINT fk_benefitparty_premium FOREIGN KEY (PremiumCode, ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName) REFERENCES ContractPremium(PremiumCode, ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName),
        CONSTRAINT fk_benefitparty_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID);

-- ======== Section: Ratebook ========

ALTER TABLE ProductSeries_h
    ADD CONSTRAINT fk_series_product FOREIGN KEY (LineOfBusiness) REFERENCES Product_h(LineOfBusiness);

ALTER TABLE ProductPlan_h
    ADD CONSTRAINT fk_plan_series FOREIGN KEY (LineOfBusiness, SeriesName) REFERENCES ProductSeries_h(LineOfBusiness, SeriesName);

ALTER TABLE ProductRider_h
    ADD CONSTRAINT fk_rider_plan FOREIGN KEY (LineOfBusiness, SeriesName, PlanName) REFERENCES ProductPlan_h(LineOfBusiness, SeriesName, PlanName);

ALTER TABLE ProductPlan_GovernmentAgency
    ADD CONSTRAINT fk_plangov_plan FOREIGN KEY (LineOfBusiness, SeriesName, PlanName) REFERENCES ProductPlan_h(LineOfBusiness, SeriesName, PlanName),
        CONSTRAINT fk_plangov_agency FOREIGN KEY (AgencyID) REFERENCES GovernmentAgency(AgencyID);

ALTER TABLE ProductPlanGuidelines
    ADD CONSTRAINT fk_ppg_rider FOREIGN KEY (LineOfBusiness, SeriesName, PlanName, RiderName) REFERENCES ProductRider_h(LineOfBusiness, SeriesName, PlanName, RiderName);

ALTER TABLE ProductSeriesGuideline
    ADD CONSTRAINT fk_psg_series FOREIGN KEY (LineOfBusiness, SeriesName) REFERENCES ProductSeries_h(LineOfBusiness, SeriesName);

ALTER TABLE RateTier
    ADD CONSTRAINT fk_ratetier_series FOREIGN KEY (LineOfBusiness, SeriesName) REFERENCES ProductSeries_h(LineOfBusiness, SeriesName);

ALTER TABLE RenewalQualifierRate
    ADD CONSTRAINT fk_renewalrate_series FOREIGN KEY (LineOfBusiness, SeriesName) REFERENCES ProductSeries_h(LineOfBusiness, SeriesName);

-- ======== Section: Customer ========

ALTER TABLE CustomerAddress
    ADD CONSTRAINT fk_address_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID);

ALTER TABLE CustomerImage
    ADD CONSTRAINT fk_image_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID);

ALTER TABLE CustomerRelation
    ADD CONSTRAINT fk_relation_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
        CONSTRAINT fk_relation_relatedcust FOREIGN KEY (RelatedCustomerID) REFERENCES Customer(CustomerID);

ALTER TABLE CustomerAlias
    ADD CONSTRAINT fk_alias_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID);

-- ======== Section: Claim ========

ALTER TABLE Claim
    ADD CONSTRAINT fk_claim_fi FOREIGN KEY (FIName) REFERENCES FinancialInstitution(FIName);

ALTER TABLE ClaimNote
    ADD CONSTRAINT fk_claimnote_claim FOREIGN KEY (ClaimNumber) REFERENCES Claim(ClaimNumber),
        CONSTRAINT fk_claimnote_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber);

ALTER TABLE ClaimImage
    ADD CONSTRAINT fk_claimimage_claim FOREIGN KEY (ClaimNumber) REFERENCES Claim(ClaimNumber);

ALTER TABLE ClaimEvent
    ADD CONSTRAINT fk_claimevent_claim FOREIGN KEY (ClaimNumber) REFERENCES Claim(ClaimNumber);

ALTER TABLE Claimant_Participant
    ADD CONSTRAINT fk_claimant_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber),
        CONSTRAINT fk_claimant_claim FOREIGN KEY (ClaimNumber) REFERENCES Claim(ClaimNumber),
        CONSTRAINT fk_claimant_customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
        CONSTRAINT fk_claimant_participant FOREIGN KEY (ParticipantCustomerID) REFERENCES Customer(CustomerID);

ALTER TABLE ClaimantImage
    ADD CONSTRAINT fk_claimantimage_claim FOREIGN KEY (ClaimNumber) REFERENCES Claim(ClaimNumber),
        CONSTRAINT fk_claimantimage_contract FOREIGN KEY (ContractNumber) REFERENCES Contract_h(ContractNumber);

ALTER TABLE Coverage_Claim
    ADD CONSTRAINT fk_covclaim_coverage FOREIGN KEY (CoverageID) REFERENCES Coverage(CoverageID),
        CONSTRAINT fk_covclaim_claim FOREIGN KEY (ClaimNumber) REFERENCES Claim(ClaimNumber);

-- ======== Section: Associate ========

ALTER TABLE Associate_h
    ADD CONSTRAINT fk_assoc_geocode FOREIGN KEY (GeoCode) REFERENCES GeoCode(GeoCode);

ALTER TABLE Account_Associate
    ADD CONSTRAINT fk_acctassoc_role FOREIGN KEY (Role) REFERENCES AssociateRole(Role),
        CONSTRAINT fk_acctassoc_mgmtcontract FOREIGN KEY (SitCode, CompanyCode, WritingNumber, Level, IssueDate) REFERENCES ManagerContract(SitCode, CompanyCode, WritingNumber, Level, IssueDate),
        CONSTRAINT fk_acctassoc_account FOREIGN KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode) REFERENCES Account_h(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode);

ALTER TABLE AssociateService
    ADD CONSTRAINT fk_assocsvc_acctassoc FOREIGN KEY (SitCode, CompanyCode, WritingNumber, AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, Level, IssueDate, Role) REFERENCES Account_Associate(SitCode, CompanyCode, WritingNumber, AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, Level, IssueDate, Role);

ALTER TABLE ManagerContract
    ADD CONSTRAINT fk_mgmtcontract_writing FOREIGN KEY (CompanyCode, WritingNumber, IssueDate) REFERENCES WritingNumber(CompanyCode, WritingNumber, IssueDate),
        CONSTRAINT fk_mgmtcontract_parent FOREIGN KEY (ParentSitCode, ParentCompanyCode, ParentWritingNumber, ParentLevel, ParentIssueDate) REFERENCES ManagerContract(SitCode, CompanyCode, WritingNumber, Level, IssueDate),
        CONSTRAINT fk_mgmtcontract_role FOREIGN KEY (Role) REFERENCES AssociateRole(Role),
        CONSTRAINT fk_mgmtcontract_assoc FOREIGN KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES Associate_h(AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB),
        CONSTRAINT fk_mgmtcontract_geo FOREIGN KEY (TerritoryName, StateOperationName, StateOperationDivisionName, RegionName, DistrictName, StateCode, StartDate) REFERENCES CoordPositionProdChain(TerritoryName, StateOperationName, StateOperationDivisionName, RegionName, DistrictName, StateCode, StartDate);

ALTER TABLE WritingNumber
    ADD CONSTRAINT fk_writing_level FOREIGN KEY (Level) REFERENCES Level(Level),
        CONSTRAINT fk_writing_dba FOREIGN KEY (DBAName) REFERENCES Assoc_DBAs(DBAName),
        CONSTRAINT fk_writing_assoc FOREIGN KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES Associate_h(AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB);

ALTER TABLE StateCoordinators
    ADD CONSTRAINT fk_statecoord_level FOREIGN KEY (Level) REFERENCES Level(Level),
        CONSTRAINT fk_statecoord_role FOREIGN KEY (Role) REFERENCES StateRole(Role),
        CONSTRAINT fk_statecoord_assoc FOREIGN KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES Associate_h(AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB),
        CONSTRAINT fk_statecoord_div FOREIGN KEY (StateOperationDivisionName, StartDate) REFERENCES StateOperationDivision(StateOperationDivisionName, StartDate);

ALTER TABLE RegionalCoordinators
    ADD CONSTRAINT fk_regcoord_level FOREIGN KEY (Level) REFERENCES Level(Level),
        CONSTRAINT fk_regcoord_role FOREIGN KEY (Role) REFERENCES RegionRole(Role),
        CONSTRAINT fk_regcoord_assoc FOREIGN KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES Associate_h(AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB),
        CONSTRAINT fk_regcoord_region FOREIGN KEY (RegionName, StartDate) REFERENCES Region(RegionName, StartDate);

ALTER TABLE DistrictCoordinators
    ADD CONSTRAINT fk_distcoord_level FOREIGN KEY (Level) REFERENCES Level(Level),
        CONSTRAINT fk_distcoord_role FOREIGN KEY (Role) REFERENCES DistrictRole(Role),
        CONSTRAINT fk_distcoord_assoc FOREIGN KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES Associate_h(AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB),
        CONSTRAINT fk_distcoord_district FOREIGN KEY (DistrictName, StartDate) REFERENCES District(DistrictName, StartDate);

ALTER TABLE ASC
    ADD CONSTRAINT fk_asc_level FOREIGN KEY (Level) REFERENCES Level(Level),
        CONSTRAINT fk_asc_assoc FOREIGN KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES Associate_h(AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB);

ALTER TABLE Assoc_DBAs
    ADD CONSTRAINT fk_dba_assoc FOREIGN KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES Associate_h(AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB);

ALTER TABLE License
    ADD CONSTRAINT fk_license_agency FOREIGN KEY (AgencyID) REFERENCES GovernmentAgency(AgencyID),
        CONSTRAINT fk_license_product FOREIGN KEY (LineOfBusiness) REFERENCES Product_h(LineOfBusiness);

ALTER TABLE License_WritingNumber
    ADD CONSTRAINT fk_licwriting_license FOREIGN KEY (LicenseState, LicenseNumber) REFERENCES License(LicenseState, LicenseNumber),
        CONSTRAINT fk_licwriting_writing FOREIGN KEY (CompanyCode, WritingNumber, IssueDate) REFERENCES WritingNumber(CompanyCode, WritingNumber, IssueDate);

ALTER TABLE GovAgencyDefinition
    ADD CONSTRAINT fk_govdef_agency FOREIGN KEY (AgencyID) REFERENCES GovernmentAgency(AgencyID);

ALTER TABLE Region
    ADD CONSTRAINT fk_region_geocode FOREIGN KEY (GeoCode) REFERENCES GeoCode(GeoCode),
        CONSTRAINT fk_region_div FOREIGN KEY (StateOperationDivisionName, StartDate) REFERENCES StateOperationDivision(StateOperationDivisionName, StartDate);

ALTER TABLE District
    ADD CONSTRAINT fk_district_geocode FOREIGN KEY (GeoCode) REFERENCES GeoCode(GeoCode),
        CONSTRAINT fk_district_region FOREIGN KEY (RegionName, StartDate) REFERENCES Region(RegionName, StartDate);

ALTER TABLE AssocRelation
    ADD CONSTRAINT fk_assocrel_assoc FOREIGN KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES Associate_h(AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB);

ALTER TABLE AssocMaterial
    ADD CONSTRAINT fk_assocmat_material FOREIGN KEY (MaterialName) REFERENCES Material(MaterialName),
        CONSTRAINT fk_assocmat_assoc FOREIGN KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES Associate_h(AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB);

ALTER TABLE Prospect
    ADD CONSTRAINT fk_prospect_account FOREIGN KEY (AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode) REFERENCES Account_h(AccountName, AccountName2, LocationAddress1, LocationAddress2, LocationCity, LocationState, LocationZip, CompanyCode),
        CONSTRAINT fk_prospect_assoc FOREIGN KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES Associate_h(AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB);

ALTER TABLE ProspectItem
    ADD CONSTRAINT fk_prospectitem_prospect FOREIGN KEY (ProspectName, ProspectAddress1, ProspectAddress2, ProspectCity, ProspectState, ProspectZip) REFERENCES Prospect(ProspectName, ProspectAddress1, ProspectAddress2, ProspectCity, ProspectState, ProspectZip);

ALTER TABLE StateAssistant
    ADD CONSTRAINT fk_stateasst_role FOREIGN KEY (Role) REFERENCES StateRole(Role),
        CONSTRAINT fk_stateasst_coord FOREIGN KEY (StateOperationDivisionName, Role, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES StateCoordinators(StateOperationDivisionName, Role, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB);

ALTER TABLE RegionAssistant
    ADD CONSTRAINT fk_regasst_role FOREIGN KEY (Role) REFERENCES RegionRole(Role),
        CONSTRAINT fk_regasst_coord FOREIGN KEY (RegionName, StateOperationDivisionName, Role, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES RegionalCoordinators(RegionName, StateOperationDivisionName, Role, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB);

ALTER TABLE DistrictAssistant
    ADD CONSTRAINT fk_distasst_role FOREIGN KEY (Role) REFERENCES DistrictRole(Role),
        CONSTRAINT fk_distasst_coord FOREIGN KEY (DistrictName, RegionName, Role, StateOperationDivisionName, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES DistrictCoordinators(DistrictName, RegionName, Role, StateOperationDivisionName, TerritoryName, StateOperationName, StateCode, Level, StartDate, AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB);

ALTER TABLE TerritoryCoordinator
    ADD CONSTRAINT fk_tercoord_emp FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
        CONSTRAINT fk_tercoord_terr FOREIGN KEY (TerritoryName, StartDate) REFERENCES Territory(TerritoryName, StartDate),
        CONSTRAINT fk_tercoord_level FOREIGN KEY (Level) REFERENCES Level(Level);

ALTER TABLE AssocPhone
    ADD CONSTRAINT fk_assocphone_type FOREIGN KEY (PhoneType) REFERENCES PhoneType(PhoneType),
        CONSTRAINT fk_assocphone_assoc FOREIGN KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES Associate_h(AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB);

ALTER TABLE StateOperation
    ADD CONSTRAINT fk_stateop_terr FOREIGN KEY (TerritoryName, StartDate) REFERENCES Territory(TerritoryName, StartDate);

ALTER TABLE StateOperationDivision
    ADD CONSTRAINT fk_stateopdiv_stateop FOREIGN KEY (StateOperationName, StartDate) REFERENCES StateOperation(StateOperationName, StartDate),
        CONSTRAINT fk_stateopdiv_state FOREIGN KEY (StateCode) REFERENCES State(StateCode);

ALTER TABLE County
    ADD CONSTRAINT fk_county_state FOREIGN KEY (StateCode) REFERENCES State(StateCode);

ALTER TABLE CountyZipCode
    ADD CONSTRAINT fk_countyzip_state FOREIGN KEY (StateCode) REFERENCES State(StateCode);

ALTER TABLE Region_ZipCode
    ADD CONSTRAINT fk_regzip_region FOREIGN KEY (RegionName, StartDate) REFERENCES Region(RegionName, StartDate);

ALTER TABLE CoordPositionProdChain
    ADD CONSTRAINT fk_chain_terr FOREIGN KEY (TerritoryName, StartDate) REFERENCES Territory(TerritoryName, StartDate),
        CONSTRAINT fk_chain_dist FOREIGN KEY (DistrictName, StartDate) REFERENCES District(DistrictName, StartDate),
        CONSTRAINT fk_chain_reg FOREIGN KEY (RegionName, StartDate) REFERENCES Region(RegionName, StartDate),
        CONSTRAINT fk_chain_div FOREIGN KEY (StateOperationDivisionName, StartDate) REFERENCES StateOperationDivision(StateOperationDivisionName, StartDate);

ALTER TABLE CoordPosition_ProductionAsset
    ADD CONSTRAINT fk_asset_chain FOREIGN KEY (TerritoryName, StateOperationName, StateOperationDivisionName, RegionName, DistrictName, StateCode, StartDate) REFERENCES CoordPositionProdChain(TerritoryName, StateOperationName, StateOperationDivisionName, RegionName, DistrictName, StateCode, StartDate),
        CONSTRAINT fk_asset_premium FOREIGN KEY (PremiumCode, ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName) REFERENCES ContractPremium(PremiumCode, ContractNumber, LineOfBusiness, SeriesName, PlanName, RiderName);

ALTER TABLE ContestCriteria
    ADD CONSTRAINT fk_criteria_contest FOREIGN KEY (ContestName) REFERENCES Contest(ContestName);

ALTER TABLE Territory_Contest
    ADD CONSTRAINT fk_terrcontest_contest FOREIGN KEY (ContestName) REFERENCES Contest(ContestName),
        CONSTRAINT fk_terrcontest_terr FOREIGN KEY (TerritoryName, ContestStartDate) REFERENCES Territory(TerritoryName, StartDate);

ALTER TABLE StateOpDiv_Contest
    ADD CONSTRAINT fk_divcontest_contest FOREIGN KEY (ContestName) REFERENCES Contest(ContestName),
        CONSTRAINT fk_divcontest_div FOREIGN KEY (StateOperationDivisionName, ContestStartDate) REFERENCES StateOperationDivision(StateOperationDivisionName, StartDate);

ALTER TABLE Regional_Contest
    ADD CONSTRAINT fk_regcontest_contest FOREIGN KEY (ContestName) REFERENCES Contest(ContestName),
        CONSTRAINT fk_regcontest_reg FOREIGN KEY (RegionName, ContestStartDate) REFERENCES Region(RegionName, StartDate);

ALTER TABLE District_Contest
    ADD CONSTRAINT fk_distcontest_contest FOREIGN KEY (ContestName) REFERENCES Contest(ContestName),
        CONSTRAINT fk_distcontest_dist FOREIGN KEY (DistrictName, ContestStartDate) REFERENCES District(DistrictName, StartDate);

ALTER TABLE Assoc_Contest
    ADD CONSTRAINT fk_assoccontest_contest FOREIGN KEY (ContestName) REFERENCES Contest(ContestName),
        CONSTRAINT fk_assoccontest_assoc FOREIGN KEY (AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB) REFERENCES Associate_h(AssocLastName, AssocFirstName, AssocMiddleInitial, AssocDOB);

-- ======== Section: Health ========

ALTER TABLE PatientHealthSurvey
    ADD CONSTRAINT fk_phs_customer FOREIGN KEY (CustomerID) REFERENCES Customer (CustomerID);

ALTER TABLE ChronicDiseaseRecord
    ADD CONSTRAINT fk_cdr_customer FOREIGN KEY (CustomerID) REFERENCES Customer (CustomerID);

ALTER TABLE Disease_Claim
    ADD CONSTRAINT fk_chronic_disease_record FOREIGN KEY (DiseaseRecordID) REFERENCES ChronicDiseaseRecord(DiseaseRecordID),
        CONSTRAINT fk_claim FOREIGN KEY (ClaimNumber) REFERENCES Claim(ClaimNumber);