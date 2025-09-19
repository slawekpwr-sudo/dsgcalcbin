.class public Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;
.super Lcom/taobao/aranger/core/ipc/channel/BaseRemoteChannel;
.source "DefaultRemoteChannel.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mContentResolver:Landroid/content/ContentResolver;

.field private final mRemoteProviderUri:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/net/Uri;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/taobao/aranger/core/ipc/channel/BaseRemoteChannel;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->mRemoteProviderUri:Landroid/net/Uri;

    .line 35
    invoke-static {}, Lcom/taobao/aranger/ARanger;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->mContentResolver:Landroid/content/ContentResolver;

    return-void
.end method

.method static synthetic access$000(Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;)Landroid/net/Uri;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->mRemoteProviderUri:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$100(Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;)Landroid/content/ContentResolver;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->mContentResolver:Landroid/content/ContentResolver;

    return-object p0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private call(Ljava/lang/String;Landroid/os/Bundle;Z)Lcom/taobao/aranger/core/entity/Reply;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/taobao/aranger/exception/IPCException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    .line 60
    :try_start_0
    new-instance p3, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel$1;

    invoke-direct {p3, p0, p1, p2}, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel$1;-><init>(Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-static {p3}, Lcom/taobao/aranger/utils/IPCThreadCaller;->execute(Ljava/lang/Runnable;)V

    .line 70
    invoke-static {}, Lcom/taobao/aranger/core/entity/Reply;->obtain()Lcom/taobao/aranger/core/entity/Reply;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/taobao/aranger/core/entity/Reply;->setResult(Ljava/lang/Object;)Lcom/taobao/aranger/core/entity/Reply;

    move-result-object p1

    return-object p1

    .line 73
    :cond_0
    iget-object p3, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->mRemoteProviderUri:Landroid/net/Uri;

    invoke-virtual {p3, v1}, Landroid/content/ContentResolver;->acquireUnstableContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object p3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, ""

    if-eqz p3, :cond_1

    .line 74
    :try_start_1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x11

    if-lt v2, v3, :cond_1

    .line 75
    invoke-virtual {p3, p1, v1, p2}, Landroid/content/ContentProviderClient;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    goto :goto_0

    .line 77
    :cond_1
    iget-object p3, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v2, p0, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->mRemoteProviderUri:Landroid/net/Uri;

    invoke-virtual {p3, v2, p1, v1, p2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    .line 79
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string p2, "reply"

    .line 80
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/taobao/aranger/core/entity/Reply;

    if-nez p1, :cond_2

    .line 81
    invoke-static {}, Lcom/taobao/aranger/core/entity/Reply;->obtain()Lcom/taobao/aranger/core/entity/Reply;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/taobao/aranger/core/entity/Reply;->setResult(Ljava/lang/Object;)Lcom/taobao/aranger/core/entity/Reply;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_2
    return-object p1

    :catch_0
    move-exception p1

    .line 84
    instance-of p2, p1, Landroid/os/RemoteException;

    if-eqz p2, :cond_3

    .line 85
    new-instance p2, Lcom/taobao/aranger/exception/IPCException;

    const/4 p3, 0x1

    invoke-direct {p2, p3, p1}, Lcom/taobao/aranger/exception/IPCException;-><init>(ILjava/lang/Throwable;)V

    throw p2

    .line 87
    :cond_3
    new-instance p2, Lcom/taobao/aranger/exception/IPCException;

    const/16 p3, 0x9

    invoke-direct {p2, p3, p1}, Lcom/taobao/aranger/exception/IPCException;-><init>(ILjava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public internalConnect()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/taobao/aranger/exception/IPCException;
        }
    .end annotation

    const-string v0, "connect"

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 47
    invoke-direct {p0, v0, v1, v2}, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->call(Ljava/lang/String;Landroid/os/Bundle;Z)Lcom/taobao/aranger/core/entity/Reply;

    return-void
.end method

.method public internalRecycle(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/taobao/aranger/exception/IPCException;
        }
    .end annotation

    .line 52
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 53
    check-cast p1, Ljava/util/ArrayList;

    const-string v1, "keys"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const-string p1, "recycle_remote"

    const/4 v1, 0x1

    .line 54
    invoke-direct {p0, p1, v0, v1}, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->call(Ljava/lang/String;Landroid/os/Bundle;Z)Lcom/taobao/aranger/core/entity/Reply;

    return-void
.end method

.method public internalSendCall(Lcom/taobao/aranger/core/entity/Call;)Lcom/taobao/aranger/core/entity/Reply;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/taobao/aranger/exception/IPCException;
        }
    .end annotation

    .line 40
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "call"

    .line 41
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 42
    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Call;->isOneWay()Z

    move-result p1

    invoke-direct {p0, v1, v0, p1}, Lcom/taobao/aranger/core/ipc/channel/DefaultRemoteChannel;->call(Ljava/lang/String;Landroid/os/Bundle;Z)Lcom/taobao/aranger/core/entity/Reply;

    move-result-object p1

    return-object p1
.end method
