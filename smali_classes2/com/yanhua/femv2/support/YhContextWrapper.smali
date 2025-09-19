.class public Lcom/yanhua/femv2/support/YhContextWrapper;
.super Landroid/content/ContextWrapper;
.source "YhContextWrapper.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static getSystemLocale(Landroid/content/res/Configuration;)Ljava/util/Locale;
    .locals 1

    .line 55
    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    return-object p0
.end method

.method public static getSystemLocaleLegacy(Landroid/content/res/Configuration;)Ljava/util/Locale;
    .locals 0

    .line 50
    iget-object p0, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    return-object p0
.end method

.method public static setSystemLocale(Landroid/content/res/Configuration;Ljava/util/Locale;)V
    .locals 0

    .line 65
    invoke-virtual {p0, p1}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    return-void
.end method

.method public static setSystemLocaleLegacy(Landroid/content/res/Configuration;Ljava/util/Locale;)V
    .locals 0

    .line 60
    iput-object p1, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    return-void
.end method

.method public static wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;
    .locals 3

    .line 21
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 23
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_0

    .line 24
    invoke-static {v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->getSystemLocale(Landroid/content/res/Configuration;)Ljava/util/Locale;

    goto :goto_0

    .line 26
    :cond_0
    invoke-static {v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->getSystemLocaleLegacy(Landroid/content/res/Configuration;)Ljava/util/Locale;

    .line 30
    :goto_0
    new-instance v1, Ljava/util/Locale;

    invoke-direct {v1, p1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    .line 32
    invoke-static {v1}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 33
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v2, :cond_1

    .line 34
    invoke-static {v0, v1}, Lcom/yanhua/femv2/support/YhContextWrapper;->setSystemLocale(Landroid/content/res/Configuration;Ljava/util/Locale;)V

    goto :goto_1

    .line 36
    :cond_1
    invoke-static {v0, v1}, Lcom/yanhua/femv2/support/YhContextWrapper;->setSystemLocaleLegacy(Landroid/content/res/Configuration;Ljava/util/Locale;)V

    .line 43
    :goto_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p0

    .line 45
    new-instance p1, Lcom/yanhua/femv2/support/YhContextWrapper;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/support/YhContextWrapper;-><init>(Landroid/content/Context;)V

    return-object p1
.end method
