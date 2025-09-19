.class Lcom/taobao/accs/base/BaseReceiver$1;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/taobao/accs/base/BaseReceiver;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$intent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/taobao/accs/base/BaseReceiver;Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/taobao/accs/base/BaseReceiver$1;->this$0:Lcom/taobao/accs/base/BaseReceiver;

    iput-object p2, p0, Lcom/taobao/accs/base/BaseReceiver$1;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/taobao/accs/base/BaseReceiver$1;->val$intent:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 26
    iget-object v0, p0, Lcom/taobao/accs/base/BaseReceiver$1;->this$0:Lcom/taobao/accs/base/BaseReceiver;

    invoke-static {v0}, Lcom/taobao/accs/base/BaseReceiver;->access$000(Lcom/taobao/accs/base/BaseReceiver;)Lcom/taobao/accs/base/IBaseReceiver;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/accs/base/BaseReceiver$1;->val$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/taobao/accs/base/BaseReceiver$1;->val$intent:Landroid/content/Intent;

    invoke-interface {v0, v1, v2}, Lcom/taobao/accs/base/IBaseReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method
