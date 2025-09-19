.class public Lcom/yanhua/femv2/utils/LanguageUtil;
.super Ljava/lang/Object;
.source "LanguageUtil.java"


# static fields
.field public static final LANGUAGE_CN:Ljava/lang/String; = "cn"

.field public static final LANGUAGE_EN:Ljava/lang/String; = "en"

.field public static final LANGUAGE_ZH:Ljava/lang/String; = "zh"

.field public static final LANGUAGE_ZH_CN:Ljava/lang/String; = "zh-cn"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLocalSettingLang(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "en"

    .line 24
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    const-string p0, "zh"

    return-object p0
.end method

.method public static getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "en"

    .line 14
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    const-string p0, "zh-cn"

    return-object p0
.end method

.method public static getServerUpdateResLang(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "en"

    .line 19
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    const-string p0, "cn"

    return-object p0
.end method
