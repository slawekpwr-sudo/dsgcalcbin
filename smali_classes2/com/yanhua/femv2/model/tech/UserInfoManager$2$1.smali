.class Lcom/yanhua/femv2/model/tech/UserInfoManager$2$1;
.super Ljava/lang/Object;
.source "UserInfoManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/UserInfoManager$2;->onResult(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/model/tech/UserInfoManager$2;

.field final synthetic val$friendList:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/model/tech/UserInfoManager$2;Ljava/util/Map;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$2$1;->this$0:Lcom/yanhua/femv2/model/tech/UserInfoManager$2;

    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$2$1;->val$friendList:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 155
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$2$1;->this$0:Lcom/yanhua/femv2/model/tech/UserInfoManager$2;

    iget v0, v0, Lcom/yanhua/femv2/model/tech/UserInfoManager$2;->val$userId:I

    iget-object v1, p0, Lcom/yanhua/femv2/model/tech/UserInfoManager$2$1;->val$friendList:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->access$200(ILjava/util/Map;)V

    return-void
.end method
