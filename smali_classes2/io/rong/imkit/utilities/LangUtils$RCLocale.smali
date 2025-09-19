.class public Lio/rong/imkit/utilities/LangUtils$RCLocale;
.super Ljava/lang/Object;
.source "LangUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/utilities/LangUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RCLocale"
.end annotation


# static fields
.field public static final LOCALE_AUTO:Lio/rong/imkit/utilities/LangUtils$RCLocale;

.field public static final LOCALE_CHINA:Lio/rong/imkit/utilities/LangUtils$RCLocale;

.field public static final LOCALE_US:Lio/rong/imkit/utilities/LangUtils$RCLocale;


# instance fields
.field private rcLocale:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 55
    new-instance v0, Lio/rong/imkit/utilities/LangUtils$RCLocale;

    const-string v1, "zh"

    invoke-direct {v0, v1}, Lio/rong/imkit/utilities/LangUtils$RCLocale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/rong/imkit/utilities/LangUtils$RCLocale;->LOCALE_CHINA:Lio/rong/imkit/utilities/LangUtils$RCLocale;

    .line 59
    new-instance v0, Lio/rong/imkit/utilities/LangUtils$RCLocale;

    const-string v1, "en"

    invoke-direct {v0, v1}, Lio/rong/imkit/utilities/LangUtils$RCLocale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/rong/imkit/utilities/LangUtils$RCLocale;->LOCALE_US:Lio/rong/imkit/utilities/LangUtils$RCLocale;

    .line 63
    new-instance v0, Lio/rong/imkit/utilities/LangUtils$RCLocale;

    const-string v1, "auto"

    invoke-direct {v0, v1}, Lio/rong/imkit/utilities/LangUtils$RCLocale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lio/rong/imkit/utilities/LangUtils$RCLocale;->LOCALE_AUTO:Lio/rong/imkit/utilities/LangUtils$RCLocale;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Lio/rong/imkit/utilities/LangUtils$RCLocale;->rcLocale:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imkit/utilities/LangUtils$RCLocale;
    .locals 1

    .line 89
    sget-object v0, Lio/rong/imkit/utilities/LangUtils$RCLocale;->LOCALE_CHINA:Lio/rong/imkit/utilities/LangUtils$RCLocale;

    invoke-virtual {v0}, Lio/rong/imkit/utilities/LangUtils$RCLocale;->value()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    sget-object p0, Lio/rong/imkit/utilities/LangUtils$RCLocale;->LOCALE_CHINA:Lio/rong/imkit/utilities/LangUtils$RCLocale;

    goto :goto_0

    .line 91
    :cond_0
    sget-object v0, Lio/rong/imkit/utilities/LangUtils$RCLocale;->LOCALE_US:Lio/rong/imkit/utilities/LangUtils$RCLocale;

    invoke-virtual {v0}, Lio/rong/imkit/utilities/LangUtils$RCLocale;->value()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 92
    sget-object p0, Lio/rong/imkit/utilities/LangUtils$RCLocale;->LOCALE_US:Lio/rong/imkit/utilities/LangUtils$RCLocale;

    goto :goto_0

    .line 94
    :cond_1
    sget-object p0, Lio/rong/imkit/utilities/LangUtils$RCLocale;->LOCALE_AUTO:Lio/rong/imkit/utilities/LangUtils$RCLocale;

    :goto_0
    return-object p0
.end method


# virtual methods
.method public toLocale()Ljava/util/Locale;
    .locals 2

    .line 77
    iget-object v0, p0, Lio/rong/imkit/utilities/LangUtils$RCLocale;->rcLocale:Ljava/lang/String;

    sget-object v1, Lio/rong/imkit/utilities/LangUtils$RCLocale;->LOCALE_CHINA:Lio/rong/imkit/utilities/LangUtils$RCLocale;

    invoke-virtual {v1}, Lio/rong/imkit/utilities/LangUtils$RCLocale;->value()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    sget-object v0, Ljava/util/Locale;->CHINESE:Ljava/util/Locale;

    goto :goto_0

    .line 79
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/utilities/LangUtils$RCLocale;->rcLocale:Ljava/lang/String;

    sget-object v1, Lio/rong/imkit/utilities/LangUtils$RCLocale;->LOCALE_US:Lio/rong/imkit/utilities/LangUtils$RCLocale;

    invoke-virtual {v1}, Lio/rong/imkit/utilities/LangUtils$RCLocale;->value()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 80
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    goto :goto_0

    .line 82
    :cond_1
    invoke-static {}, Lio/rong/imkit/utilities/LangUtils;->getSystemLocale()Ljava/util/Locale;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public value()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lio/rong/imkit/utilities/LangUtils$RCLocale;->rcLocale:Ljava/lang/String;

    return-object v0
.end method
