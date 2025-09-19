.class final Lcom/taobao/accs/utl/d;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:I

.field final synthetic d:Lcom/taobao/accs/base/AccsDataListener;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:[B

.field final synthetic g:Lcom/taobao/accs/base/TaoBaseService$ExtraInfo;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;ILcom/taobao/accs/base/AccsDataListener;Ljava/lang/String;[BLcom/taobao/accs/base/TaoBaseService$ExtraInfo;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/taobao/accs/utl/d;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/taobao/accs/utl/d;->b:Ljava/lang/String;

    iput p3, p0, Lcom/taobao/accs/utl/d;->c:I

    iput-object p4, p0, Lcom/taobao/accs/utl/d;->d:Lcom/taobao/accs/base/AccsDataListener;

    iput-object p5, p0, Lcom/taobao/accs/utl/d;->e:Ljava/lang/String;

    iput-object p6, p0, Lcom/taobao/accs/utl/d;->f:[B

    iput-object p7, p0, Lcom/taobao/accs/utl/d;->g:Lcom/taobao/accs/base/TaoBaseService$ExtraInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 108
    sget-object v0, Lcom/taobao/accs/utl/ALog$Level;->D:Lcom/taobao/accs/utl/ALog$Level;

    invoke-static {v0}, Lcom/taobao/accs/utl/ALog;->isPrintLog(Lcom/taobao/accs/utl/ALog$Level;)Z

    move-result v0

    const-string v1, "accs-impaas"

    const/4 v2, 0x2

    const/4 v3, 0x1

    const-string v4, "dataId"

    const/4 v5, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/taobao/accs/utl/d;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 109
    :cond_0
    sget-object v0, Lcom/taobao/accs/utl/a;->TAG:Ljava/lang/String;

    const/16 v6, 0x8

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v5

    iget-object v7, p0, Lcom/taobao/accs/utl/d;->b:Ljava/lang/String;

    aput-object v7, v6, v3

    const-string v7, "serviceId"

    aput-object v7, v6, v2

    const/4 v7, 0x3

    iget-object v8, p0, Lcom/taobao/accs/utl/d;->a:Ljava/lang/String;

    aput-object v8, v6, v7

    const/4 v7, 0x4

    const-string v8, "command"

    aput-object v8, v6, v7

    const/4 v7, 0x5

    iget v8, p0, Lcom/taobao/accs/utl/d;->c:I

    .line 110
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x6

    const-string v8, "className"

    aput-object v8, v6, v7

    const/4 v7, 0x7

    iget-object v8, p0, Lcom/taobao/accs/utl/d;->d:Lcom/taobao/accs/base/AccsDataListener;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    const-string v7, "onData start"

    .line 109
    invoke-static {v0, v7, v6}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 112
    :cond_1
    iget-object v8, p0, Lcom/taobao/accs/utl/d;->d:Lcom/taobao/accs/base/AccsDataListener;

    iget-object v9, p0, Lcom/taobao/accs/utl/d;->a:Ljava/lang/String;

    iget-object v10, p0, Lcom/taobao/accs/utl/d;->e:Ljava/lang/String;

    iget-object v11, p0, Lcom/taobao/accs/utl/d;->b:Ljava/lang/String;

    iget-object v12, p0, Lcom/taobao/accs/utl/d;->f:[B

    iget-object v13, p0, Lcom/taobao/accs/utl/d;->g:Lcom/taobao/accs/base/TaoBaseService$ExtraInfo;

    invoke-interface/range {v8 .. v13}, Lcom/taobao/accs/base/AccsDataListener;->onData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLcom/taobao/accs/base/TaoBaseService$ExtraInfo;)V

    .line 113
    sget-object v0, Lcom/taobao/accs/utl/ALog$Level;->D:Lcom/taobao/accs/utl/ALog$Level;

    invoke-static {v0}, Lcom/taobao/accs/utl/ALog;->isPrintLog(Lcom/taobao/accs/utl/ALog$Level;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/taobao/accs/utl/d;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 114
    :cond_2
    sget-object v0, Lcom/taobao/accs/utl/a;->TAG:Ljava/lang/String;

    new-array v1, v2, [Ljava/lang/Object;

    aput-object v4, v1, v5

    iget-object v2, p0, Lcom/taobao/accs/utl/d;->b:Ljava/lang/String;

    aput-object v2, v1, v3

    const-string v2, "onData end"

    invoke-static {v0, v2, v1}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    return-void
.end method
