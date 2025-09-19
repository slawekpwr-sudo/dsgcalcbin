.class public Lcom/yanhua/femv2/utils/URLUtil;
.super Ljava/lang/Object;
.source "URLUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDownloadPortraitUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "www.iccdp.com"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "20080"

    aput-object v2, v0, v1

    const/4 v2, 0x2

    aput-object p1, v0, v2

    .line 20
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x3

    aput-object p1, v0, v1

    const p1, 0x7f10027f

    .line 19
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDownloadPortraitUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 16
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/yanhua/femv2/utils/URLUtil;->getDownloadPortraitUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getGroupPortraitUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "www.iccdp.com"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "20080"

    aput-object v2, v0, v1

    const/4 v2, 0x2

    aput-object p1, v0, v2

    .line 24
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x3

    aput-object p1, v0, v1

    const p1, 0x7f10027f

    .line 23
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getUploadPortraitUrl(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "www.iccdp.com"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "20080"

    aput-object v2, v0, v1

    const v1, 0x7f100280

    .line 28
    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
