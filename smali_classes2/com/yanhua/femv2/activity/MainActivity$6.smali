.class Lcom/yanhua/femv2/activity/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/umeng/message/tag/TagManager$TagListCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/MainActivity;

.field final synthetic val$resVersionNO:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity;I)V
    .locals 0

    .line 639
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iput p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->val$resVersionNO:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onMessage(ZLjava/lang/Object;)V
    .locals 0

    .line 639
    check-cast p2, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/activity/MainActivity$6;->onMessage(ZLjava/util/List;)V

    return-void
.end method

.method public onMessage(ZLjava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 642
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iput-object p2, p1, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    const-string p2, "language:zh-cn"

    .line 643
    iput-object p2, p1, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    .line 645
    iget-object p1, p1, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    if-eqz p1, :cond_c

    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 646
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge p2, v0, :cond_6

    .line 647
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "language"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 648
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iput-boolean v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->isHasLangtag:Z

    .line 649
    iget-object v2, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v0, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    .line 650
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->tt:Ljava/lang/String;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 651
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {v0}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/activity/MainActivity$6$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$1;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V

    new-array v1, v1, [Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    aput-object v3, v1, p1

    invoke-virtual {v0, v2, v1}, Lcom/umeng/message/tag/TagManager;->deleteTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    goto/16 :goto_1

    .line 666
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "userId"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 667
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iput-boolean v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->isHasuseridtag:Z

    .line 668
    iget-object v2, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v0, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    .line 669
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {v0}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/activity/MainActivity$6$2;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$2;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V

    new-array v1, v1, [Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    aput-object v3, v1, p1

    invoke-virtual {v0, v2, v1}, Lcom/umeng/message/tag/TagManager;->deleteTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    goto/16 :goto_1

    .line 683
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "appVersion"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 684
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v2, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v0, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    .line 685
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iput-boolean v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->isHasappVersiontag:Z

    .line 686
    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {v0}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/activity/MainActivity$6$3;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$3;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V

    new-array v1, v1, [Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    aput-object v3, v1, p1

    invoke-virtual {v0, v2, v1}, Lcom/umeng/message/tag/TagManager;->deleteTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    goto/16 :goto_1

    .line 701
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "buildVersion"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 702
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v2, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v0, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    .line 703
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iput-boolean v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->isHasbuildVersiontag:Z

    .line 704
    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {v0}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/activity/MainActivity$6$4;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$4;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V

    new-array v1, v1, [Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    aput-object v3, v1, p1

    invoke-virtual {v0, v2, v1}, Lcom/umeng/message/tag/TagManager;->deleteTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    goto :goto_1

    .line 719
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "platform"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 720
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v2, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v0, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    .line 721
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iput-boolean v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->isHasplatformtag:Z

    .line 722
    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {v0}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/activity/MainActivity$6$5;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$5;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V

    new-array v1, v1, [Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    aput-object v3, v1, p1

    invoke-virtual {v0, v2, v1}, Lcom/umeng/message/tag/TagManager;->deleteTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    goto :goto_1

    .line 737
    :cond_4
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "resourceVersion"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 738
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v2, v0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v0, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    .line 739
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iput-boolean v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->isHasresourceVersiontag:Z

    .line 740
    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {v0}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/activity/MainActivity$6$6;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$6;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V

    new-array v1, v1, [Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    aput-object v3, v1, p1

    invoke-virtual {v0, v2, v1}, Lcom/umeng/message/tag/TagManager;->deleteTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    :cond_5
    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_0

    .line 757
    :cond_6
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-boolean p2, p2, Lcom/yanhua/femv2/activity/MainActivity;->isHasLangtag:Z

    if-nez p2, :cond_7

    .line 758
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {p2}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object p2

    new-instance v0, Lcom/yanhua/femv2/activity/MainActivity$6$7;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$7;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V

    new-array v2, v1, [Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/MainActivity;->langtag:Ljava/lang/String;

    aput-object v3, v2, p1

    invoke-virtual {p2, v0, v2}, Lcom/umeng/message/tag/TagManager;->deleteTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    .line 773
    :cond_7
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-boolean p2, p2, Lcom/yanhua/femv2/activity/MainActivity;->isHasuseridtag:Z

    if-nez p2, :cond_8

    .line 774
    sget p2, Lcom/yanhua/femv2/activity/tech/LoginActivity;->LOGIN_USERID:I

    const/4 v0, -0x1

    if-eq p2, v0, :cond_8

    .line 775
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {p2}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object p2

    new-instance v0, Lcom/yanhua/femv2/activity/MainActivity$6$8;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$8;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V

    new-array v2, v1, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "userId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcom/yanhua/femv2/activity/tech/LoginActivity;->LOGIN_USERID:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, p1

    invoke-virtual {p2, v0, v2}, Lcom/umeng/message/tag/TagManager;->addTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    .line 784
    :cond_8
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-boolean p2, p2, Lcom/yanhua/femv2/activity/MainActivity;->isHasbuildVersiontag:Z

    if-nez p2, :cond_9

    .line 785
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {p2}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object p2

    new-instance v0, Lcom/yanhua/femv2/activity/MainActivity$6$9;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$9;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V

    const-string v2, "buildVersion:306"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v0, v2}, Lcom/umeng/message/tag/TagManager;->addTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    .line 793
    :cond_9
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-boolean p2, p2, Lcom/yanhua/femv2/activity/MainActivity;->isHasappVersiontag:Z

    if-nez p2, :cond_a

    .line 794
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {p2}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object p2

    new-instance v0, Lcom/yanhua/femv2/activity/MainActivity$6$10;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$10;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V

    const-string v2, "appVersion:3.0.106"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v0, v2}, Lcom/umeng/message/tag/TagManager;->addTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    .line 802
    :cond_a
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-boolean p2, p2, Lcom/yanhua/femv2/activity/MainActivity;->isHasplatformtag:Z

    if-nez p2, :cond_b

    .line 803
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {p2}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object p2

    new-instance v0, Lcom/yanhua/femv2/activity/MainActivity$6$11;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$11;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V

    new-array v2, v1, [Ljava/lang/String;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/MainActivity;->apptypename:Ljava/lang/String;

    aput-object v3, v2, p1

    invoke-virtual {p2, v0, v2}, Lcom/umeng/message/tag/TagManager;->addTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    .line 811
    :cond_b
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-boolean p2, p2, Lcom/yanhua/femv2/activity/MainActivity;->isHasresourceVersiontag:Z

    if-nez p2, :cond_c

    .line 812
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {p2}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object p2

    new-instance v0, Lcom/yanhua/femv2/activity/MainActivity$6$12;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$12;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V

    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "resourceVersion:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/yanhua/femv2/activity/MainActivity$6;->val$resVersionNO:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, p1

    invoke-virtual {p2, v0, v1}, Lcom/umeng/message/tag/TagManager;->addTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    :cond_c
    return-void
.end method
