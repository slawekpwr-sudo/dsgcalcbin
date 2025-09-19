.class Lcom/yanhua/femv2/utils/GetImgUtils$1;
.super Ljava/lang/Object;
.source "GetImgUtils.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/utils/GetImgUtils;->getLatestPhoto(Landroid/content/Context;I)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/yanhua/femv2/utils/GetImgUtils$ImgBean;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/yanhua/femv2/utils/GetImgUtils$ImgBean;Lcom/yanhua/femv2/utils/GetImgUtils$ImgBean;)I
    .locals 2

    .line 99
    iget-wide v0, p2, Lcom/yanhua/femv2/utils/GetImgUtils$ImgBean;->mTime:J

    iget-wide p1, p1, Lcom/yanhua/femv2/utils/GetImgUtils$ImgBean;->mTime:J

    sub-long/2addr v0, p1

    long-to-int p1, v0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 96
    check-cast p1, Lcom/yanhua/femv2/utils/GetImgUtils$ImgBean;

    check-cast p2, Lcom/yanhua/femv2/utils/GetImgUtils$ImgBean;

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/utils/GetImgUtils$1;->compare(Lcom/yanhua/femv2/utils/GetImgUtils$ImgBean;Lcom/yanhua/femv2/utils/GetImgUtils$ImgBean;)I

    move-result p1

    return p1
.end method
