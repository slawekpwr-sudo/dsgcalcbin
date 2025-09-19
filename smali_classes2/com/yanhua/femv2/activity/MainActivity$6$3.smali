.class Lcom/yanhua/femv2/activity/MainActivity$6$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/umeng/message/tag/TagManager$TCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity$6;->onMessage(ZLjava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/MainActivity$6;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity$6;)V
    .locals 0

    .line 686
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$6$3;->this$1:Lcom/yanhua/femv2/activity/MainActivity$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessage(ZLcom/umeng/message/common/inter/ITagManager$Result;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 690
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$6$3;->this$1:Lcom/yanhua/femv2/activity/MainActivity$6;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/MainActivity$6;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {p1}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/activity/MainActivity$6$3$1;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/MainActivity$6$3$1;-><init>(Lcom/yanhua/femv2/activity/MainActivity$6$3;)V

    const-string v0, "appVersion:3.0.106"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/umeng/message/tag/TagManager;->addTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onMessage(ZLjava/lang/Object;)V
    .locals 0

    .line 686
    check-cast p2, Lcom/umeng/message/common/inter/ITagManager$Result;

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/activity/MainActivity$6$3;->onMessage(ZLcom/umeng/message/common/inter/ITagManager$Result;)V

    return-void
.end method
