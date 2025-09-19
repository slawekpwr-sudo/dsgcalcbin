.class Lio/rong/imlib/cs/CustomServiceManager$17;
.super Lio/rong/imlib/ISendMessageCallback$Stub;
.source "CustomServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/cs/CustomServiceManager;->startCustomService(Ljava/lang/String;Lio/rong/imlib/ICustomServiceListener;Lio/rong/imlib/model/CSCustomServiceInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/cs/CustomServiceManager;

.field final synthetic val$kefuId:Ljava/lang/String;

.field final synthetic val$listener:Lio/rong/imlib/ICustomServiceListener;


# direct methods
.method constructor <init>(Lio/rong/imlib/cs/CustomServiceManager;Ljava/lang/String;Lio/rong/imlib/ICustomServiceListener;)V
    .locals 0

    .line 507
    iput-object p1, p0, Lio/rong/imlib/cs/CustomServiceManager$17;->this$0:Lio/rong/imlib/cs/CustomServiceManager;

    iput-object p2, p0, Lio/rong/imlib/cs/CustomServiceManager$17;->val$kefuId:Ljava/lang/String;

    iput-object p3, p0, Lio/rong/imlib/cs/CustomServiceManager$17;->val$listener:Lio/rong/imlib/ICustomServiceListener;

    invoke-direct {p0}, Lio/rong/imlib/ISendMessageCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 523
    iget-object p1, p0, Lio/rong/imlib/cs/CustomServiceManager$17;->val$listener:Lio/rong/imlib/ICustomServiceListener;

    if-eqz p1, :cond_0

    .line 524
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager$17;->this$0:Lio/rong/imlib/cs/CustomServiceManager;

    invoke-static {v0}, Lio/rong/imlib/cs/CustomServiceManager;->access$000(Lio/rong/imlib/cs/CustomServiceManager;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Lio/rong/imlib/ICustomServiceListener;->onError(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 515
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager$17;->this$0:Lio/rong/imlib/cs/CustomServiceManager;

    invoke-static {v0}, Lio/rong/imlib/cs/CustomServiceManager;->access$500(Lio/rong/imlib/cs/CustomServiceManager;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager$17;->val$kefuId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    if-eqz v0, :cond_0

    .line 517
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v1

    iput-wide v1, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->time:J

    :cond_0
    return-void
.end method
