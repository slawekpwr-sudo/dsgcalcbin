.class public Lcom/yanhua/femv2/support/LanguageChange;
.super Ljava/lang/Object;
.source "LanguageChange.java"


# static fields
.field public static final CHANGE_LANGUAGE_CHINA:Ljava/lang/String;

.field public static final CHANGE_LANGUAGE_DEFAULT:Ljava/lang/String; = "def"

.field public static final CHANGE_LANGUAGE_ENGLISH:Ljava/lang/String;

.field public static final LANGUAGE_NO_CHINA:I = 0x1

.field public static final LANGUAGE_NO_ENGLISH:I = 0x2

.field public static final LANG_INT_TYPE_EN:I = 0x2

.field public static final LANG_INT_TYPE_ZH:I = 0x1

.field public static final SHARE_STORAGE_KEY:Ljava/lang/String; = "language_change_current_key"

.field public static final TAG:Ljava/lang/String;

.field private static currentLanguage:Ljava/lang/String;

.field private static mInstance:Lcom/yanhua/femv2/support/LanguageChange;

.field private static final supportLanguageList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 24
    const-class v0, Lcom/yanhua/femv2/support/LanguageChange;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/LanguageChange;->TAG:Ljava/lang/String;

    .line 30
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/LanguageChange;->CHANGE_LANGUAGE_CHINA:Ljava/lang/String;

    .line 32
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/LanguageChange;->CHANGE_LANGUAGE_ENGLISH:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 34
    sget-object v1, Lcom/yanhua/femv2/support/LanguageChange;->CHANGE_LANGUAGE_CHINA:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/yanhua/femv2/support/LanguageChange;->CHANGE_LANGUAGE_ENGLISH:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/LanguageChange;->supportLanguageList:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCurrentUserLanguageName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 120
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 121
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f030004

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    .line 122
    invoke-static {v0}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    array-length v1, p0

    rem-int/2addr v0, v1

    aget-object p0, p0, v0

    return-object p0
.end method

.method public static getLanguage()Ljava/lang/String;
    .locals 2

    .line 40
    sget-object v0, Lcom/yanhua/femv2/support/LanguageChange;->mInstance:Lcom/yanhua/femv2/support/LanguageChange;

    if-eqz v0, :cond_0

    .line 42
    sget-object v0, Lcom/yanhua/femv2/support/LanguageChange;->currentLanguage:Ljava/lang/String;

    return-object v0

    .line 41
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "LanguageChange \u672a\u521d\u59cb\u5316"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getLanguageNO()I
    .locals 1

    .line 138
    sget-object v0, Lcom/yanhua/femv2/support/LanguageChange;->currentLanguage:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static getLanguageNO(Ljava/lang/String;)I
    .locals 1

    .line 130
    sget-object v0, Lcom/yanhua/femv2/support/LanguageChange;->CHANGE_LANGUAGE_ENGLISH:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method private static getSystemLanguage(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 116
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getUpdatedLocaleConfig(Landroid/content/Context;Ljava/lang/String;)Landroid/content/res/Configuration;
    .locals 2

    .line 93
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    .line 94
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x11

    if-lt v0, v1, :cond_0

    .line 95
    new-instance v0, Ljava/util/Locale;

    invoke-direct {v0, p1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p0, v0}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    goto :goto_0

    .line 99
    :cond_0
    new-instance v0, Ljava/util/Locale;

    invoke-direct {v0, p1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    .line 100
    invoke-static {v0}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    :goto_0
    return-object p0
.end method

.method public static init(Landroid/content/Context;)Z
    .locals 4

    .line 70
    sget-object v0, Lcom/yanhua/femv2/support/LanguageChange;->mInstance:Lcom/yanhua/femv2/support/LanguageChange;

    if-nez v0, :cond_0

    .line 71
    new-instance v0, Lcom/yanhua/femv2/support/LanguageChange;

    invoke-direct {v0}, Lcom/yanhua/femv2/support/LanguageChange;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/support/LanguageChange;->mInstance:Lcom/yanhua/femv2/support/LanguageChange;

    :cond_0
    const-string v0, "language_change_current_key"

    .line 72
    invoke-static {p0, v0}, Lcom/yanhua/femv2/support/LanguageChange;->readCurrentLanguageFromShareStorage(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/yanhua/femv2/support/LanguageChange;->currentLanguage:Ljava/lang/String;

    if-nez v1, :cond_3

    .line 74
    invoke-static {p0}, Lcom/yanhua/femv2/support/LanguageChange;->getSystemLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/yanhua/femv2/support/LanguageChange;->currentLanguage:Ljava/lang/String;

    .line 75
    sget-object v1, Lcom/yanhua/femv2/support/LanguageChange;->currentLanguage:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    const-string p0, "\u83b7\u53d6\u672c\u5730\u5316\u8bed\u8a00\u5931\u8d25."

    .line 76
    invoke-static {p0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    return v2

    .line 80
    :cond_1
    sget-object v3, Lcom/yanhua/femv2/support/LanguageChange;->CHANGE_LANGUAGE_CHINA:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/yanhua/femv2/support/LanguageChange;->CHANGE_LANGUAGE_CHINA:Ljava/lang/String;

    goto :goto_0

    .line 81
    :cond_2
    sget-object v1, Lcom/yanhua/femv2/support/LanguageChange;->CHANGE_LANGUAGE_ENGLISH:Ljava/lang/String;

    .line 79
    :goto_0
    invoke-static {p0, v1, v0}, Lcom/yanhua/femv2/support/LanguageChange;->writeCurrentLanguageFromShareStorage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string p0, "\u4fdd\u5b58\u8bed\u8a00\u8bbe\u7f6e\u5931\u8d25."

    .line 83
    invoke-static {p0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    return v2

    .line 87
    :cond_3
    sget-object v0, Lcom/yanhua/femv2/support/LanguageChange;->currentLanguage:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/yanhua/femv2/support/LanguageChange;->setLanguage(Landroid/content/Context;Ljava/lang/String;)Z

    .line 88
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u83b7\u53d6\u672c\u5730\u5316\u8bed\u8a00\u5b8c\u6210.\u5f53\u524d\u8bed\u8a00\uff1a"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/yanhua/femv2/support/LanguageChange;->currentLanguage:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static isNeedChangeLang(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    .line 134
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ACDP-C"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "ACDP2-C"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 135
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO(Ljava/lang/String;)I

    move-result p0

    if-eq v0, p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static readCurrentLanguageFromShareStorage(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 108
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setLanguage(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .line 45
    sget-object v0, Lcom/yanhua/femv2/support/LanguageChange;->mInstance:Lcom/yanhua/femv2/support/LanguageChange;

    if-eqz v0, :cond_2

    .line 47
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 51
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_1

    .line 52
    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/LanguageChange;->getUpdatedLocaleConfig(Landroid/content/Context;Ljava/lang/String;)Landroid/content/res/Configuration;

    move-result-object v1

    .line 55
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 56
    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    .line 57
    sput-object p1, Lcom/yanhua/femv2/support/LanguageChange;->currentLanguage:Ljava/lang/String;

    goto :goto_0

    .line 59
    :cond_1
    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/LanguageChange;->getUpdatedLocaleConfig(Landroid/content/Context;Ljava/lang/String;)Landroid/content/res/Configuration;

    move-result-object v1

    .line 62
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 63
    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    .line 64
    sput-object p1, Lcom/yanhua/femv2/support/LanguageChange;->currentLanguage:Ljava/lang/String;

    :goto_0
    const-string v0, "language_change_current_key"

    .line 66
    invoke-static {p0, p1, v0}, Lcom/yanhua/femv2/support/LanguageChange;->writeCurrentLanguageFromShareStorage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 46
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "LanguageChange \u672a\u521d\u59cb\u5316"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static writeCurrentLanguageFromShareStorage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 113
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p0

    invoke-virtual {p0, p2, p1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
