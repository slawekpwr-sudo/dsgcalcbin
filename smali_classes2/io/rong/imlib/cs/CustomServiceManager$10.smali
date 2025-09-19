.class Lio/rong/imlib/cs/CustomServiceManager$10;
.super Ljava/lang/Object;
.source "CustomServiceManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/cs/CustomServiceManager;->onReceived(Lio/rong/imlib/model/Message;IZI)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/cs/CustomServiceManager;

.field final synthetic val$csChangeModeResponseMessage:Lio/rong/message/CSChangeModeResponseMessage;

.field final synthetic val$profile:Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;


# direct methods
.method constructor <init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/message/CSChangeModeResponseMessage;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;)V
    .locals 0

    .line 326
    iput-object p1, p0, Lio/rong/imlib/cs/CustomServiceManager$10;->this$0:Lio/rong/imlib/cs/CustomServiceManager;

    iput-object p2, p0, Lio/rong/imlib/cs/CustomServiceManager$10;->val$csChangeModeResponseMessage:Lio/rong/message/CSChangeModeResponseMessage;

    iput-object p3, p0, Lio/rong/imlib/cs/CustomServiceManager$10;->val$profile:Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 329
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager$10;->val$csChangeModeResponseMessage:Lio/rong/message/CSChangeModeResponseMessage;

    invoke-virtual {v0}, Lio/rong/message/CSChangeModeResponseMessage;->getErrMsg()Ljava/lang/String;

    move-result-object v0

    .line 330
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager$10;->val$profile:Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    iget-object v1, v1, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    if-eqz v1, :cond_0

    .line 331
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager$10;->val$profile:Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    iget-object v1, v1, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    const/4 v2, 0x3

    invoke-interface {v1, v2, v0}, Lio/rong/imlib/ICustomServiceListener;->onError(ILjava/lang/String;)V

    :cond_0
    return-void
.end method
