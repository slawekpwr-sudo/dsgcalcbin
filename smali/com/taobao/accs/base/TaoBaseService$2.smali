.class Lcom/taobao/accs/base/TaoBaseService$2;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field final synthetic this$0:Lcom/taobao/accs/base/TaoBaseService;


# direct methods
.method constructor <init>(Lcom/taobao/accs/base/TaoBaseService;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/taobao/accs/base/TaoBaseService$2;->this$0:Lcom/taobao/accs/base/TaoBaseService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method
