.class Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1;
.super Ljava/lang/Object;
.source "UserLoginManager.java"

# interfaces
.implements Lcom/umeng/message/tag/TagManager$TagListCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/UserLoginManager$1;->onResult(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/model/tech/UserLoginManager$1;

.field final synthetic val$mPushAgent:Lcom/umeng/message/PushAgent;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/model/tech/UserLoginManager$1;Lcom/umeng/message/PushAgent;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1;->this$0:Lcom/yanhua/femv2/model/tech/UserLoginManager$1;

    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1;->val$mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onMessage(ZLjava/lang/Object;)V
    .locals 0

    .line 61
    check-cast p2, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1;->onMessage(ZLjava/util/List;)V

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

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 65
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ge v0, v1, :cond_1

    .line 66
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v3, "userId"

    .line 67
    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 68
    sput-boolean v2, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isHasuseridtag:Z

    .line 69
    iget-object v3, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1;->val$mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {v3}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object v3

    new-instance v4, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1$1;

    invoke-direct {v4, p0}, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1$1;-><init>(Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1;)V

    new-array v2, v2, [Ljava/lang/String;

    aput-object v1, v2, p1

    invoke-virtual {v3, v4, v2}, Lcom/umeng/message/tag/TagManager;->deleteTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 83
    :cond_1
    sget-boolean p2, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isHasuseridtag:Z

    if-nez p2, :cond_2

    .line 84
    sget p2, Lcom/yanhua/femv2/activity/tech/LoginActivity;->LOGIN_USERID:I

    const/4 v0, -0x1

    if-eq p2, v0, :cond_2

    .line 85
    iget-object p2, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1;->val$mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {p2}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object p2

    new-instance v0, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1$2;-><init>(Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1;)V

    new-array v1, v2, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "userId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v3, Lcom/yanhua/femv2/activity/tech/LoginActivity;->LOGIN_USERID:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, p1

    invoke-virtual {p2, v0, v1}, Lcom/umeng/message/tag/TagManager;->addTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V

    :cond_2
    return-void
.end method
