.class Lcom/yanhua/ble/Ble$4;
.super Ljava/lang/Object;
.source "Ble.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/ble/Ble;->sendData([B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/ble/Ble;

.field final synthetic val$data:[B


# direct methods
.method constructor <init>(Lcom/yanhua/ble/Ble;[B)V
    .locals 0

    .line 439
    iput-object p1, p0, Lcom/yanhua/ble/Ble$4;->this$0:Lcom/yanhua/ble/Ble;

    iput-object p2, p0, Lcom/yanhua/ble/Ble$4;->val$data:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 442
    iget-object v0, p0, Lcom/yanhua/ble/Ble$4;->this$0:Lcom/yanhua/ble/Ble;

    iget-object v0, v0, Lcom/yanhua/ble/Ble;->mSendingFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 443
    iget-object v0, p0, Lcom/yanhua/ble/Ble$4;->this$0:Lcom/yanhua/ble/Ble;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/ble/Ble;->access$702(Lcom/yanhua/ble/Ble;Z)Z

    .line 444
    iget-object v0, p0, Lcom/yanhua/ble/Ble$4;->this$0:Lcom/yanhua/ble/Ble;

    iget-object v1, p0, Lcom/yanhua/ble/Ble$4;->val$data:[B

    invoke-static {v0, v1}, Lcom/yanhua/ble/Ble;->access$800(Lcom/yanhua/ble/Ble;[B)V

    return-void
.end method
