.class public Lcom/yanhua/femv2/support/UpdateCheckResInfo;
.super Lcom/yanhua/femv2/support/UpdateCheckInfo;
.source "UpdateCheckResInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;
    }
.end annotation


# instance fields
.field public MainVersion:Ljava/lang/String;

.field public Message:Ljava/lang/String;

.field public MessageEn:Ljava/lang/String;

.field public Resault:I

.field public lang:Ljava/lang/String;

.field public totalSize:J

.field public versions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/UpdateCheckInfo;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getUpdateNum()J
    .locals 2

    .line 59
    iget-object v0, p0, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->versions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public getUpdateSize()J
    .locals 5

    .line 50
    iget-object v0, p0, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->versions:Ljava/util/List;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x1

    if-ge v0, v3, :cond_0

    goto :goto_1

    .line 53
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->versions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;

    .line 54
    iget v3, v3, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->FileSize:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    goto :goto_0

    :cond_1
    :goto_1
    return-wide v1
.end method
