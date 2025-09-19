.class Lcom/yanhua/femv2/model/tech/GroupInfoManager$5$1;
.super Ljava/lang/Object;
.source "GroupInfoManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;->onResult(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;

.field final synthetic val$result:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;Ljava/lang/Object;)V
    .locals 0

    .line 487
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;

    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5$1;->val$result:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 490
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;

    iget-object v0, v0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;->val$operateType:Ljava/lang/String;

    iget-object v1, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5$1;->val$result:Ljava/lang/Object;

    check-cast v1, Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5$1;->this$0:Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;

    iget-object v2, v2, Lcom/yanhua/femv2/model/tech/GroupInfoManager$5;->val$callback:Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->access$1000(Ljava/lang/String;Lorg/json/JSONObject;Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    return-void
.end method
