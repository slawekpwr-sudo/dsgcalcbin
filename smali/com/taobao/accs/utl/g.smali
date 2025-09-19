.class final Lcom/taobao/accs/utl/g;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/taobao/accs/base/AccsDataListener;

.field final synthetic b:Z


# direct methods
.method constructor <init>(Lcom/taobao/accs/base/AccsDataListener;Z)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/taobao/accs/utl/g;->a:Lcom/taobao/accs/base/AccsDataListener;

    iput-boolean p2, p0, Lcom/taobao/accs/utl/g;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 179
    iget-object v0, p0, Lcom/taobao/accs/utl/g;->a:Lcom/taobao/accs/base/AccsDataListener;

    iget-boolean v1, p0, Lcom/taobao/accs/utl/g;->b:Z

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/taobao/accs/base/AccsDataListener;->onAntiBrush(ZLcom/taobao/accs/base/TaoBaseService$ExtraInfo;)V

    return-void
.end method
