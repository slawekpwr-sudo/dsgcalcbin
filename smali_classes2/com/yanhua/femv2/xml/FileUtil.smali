.class public Lcom/yanhua/femv2/xml/FileUtil;
.super Ljava/lang/Object;
.source "FileUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ExistDir(Ljava/lang/String;)Z
    .locals 0

    .line 28
    invoke-static {p0}, Lcom/yanhua/femv2/xml/FileUtil;->ExistFile(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static ExistFile(Ljava/lang/String;)Z
    .locals 1

    .line 17
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 18
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
