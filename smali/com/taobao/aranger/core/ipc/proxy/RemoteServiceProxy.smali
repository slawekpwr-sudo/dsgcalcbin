.class public Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;
.super Ljava/lang/Object;
.source "RemoteServiceProxy.java"

# interfaces
.implements Lcom/taobao/aranger/intf/IRemoteService;


# static fields
.field private static volatile sLocalRemoteService:Lcom/taobao/aranger/intf/IRemoteService;


# instance fields
.field private final mRemote:Landroid/os/IBinder;


# direct methods
.method private constructor <init>(Landroid/os/IBinder;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method

.method public static getProxy(Landroid/os/IBinder;)Lcom/taobao/aranger/intf/IRemoteService;
    .locals 1

    const-string v0, "android.content.IContentProvider"

    .line 24
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 25
    sget-object p0, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;->sLocalRemoteService:Lcom/taobao/aranger/intf/IRemoteService;

    if-nez p0, :cond_1

    .line 26
    const-class p0, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;

    monitor-enter p0

    .line 27
    :try_start_0
    sget-object v0, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;->sLocalRemoteService:Lcom/taobao/aranger/intf/IRemoteService;

    if-nez v0, :cond_0

    .line 28
    new-instance v0, Lcom/taobao/aranger/core/ipc/provider/ARangerProvider;

    invoke-direct {v0}, Lcom/taobao/aranger/core/ipc/provider/ARangerProvider;-><init>()V

    sput-object v0, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;->sLocalRemoteService:Lcom/taobao/aranger/intf/IRemoteService;

    .line 30
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 32
    :cond_1
    :goto_0
    sget-object p0, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;->sLocalRemoteService:Lcom/taobao/aranger/intf/IRemoteService;

    return-object p0

    .line 34
    :cond_2
    new-instance v0, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;

    invoke-direct {v0, p0}, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public connect()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 71
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 73
    :try_start_0
    iget-object v1, p0, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-interface {v1, v2, v0, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw v1
.end method

.method public isRemote()Z
    .locals 2

    .line 40
    iget-object v0, p0, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;->mRemote:Landroid/os/IBinder;

    const-string v1, "android.content.IContentProvider"

    invoke-interface {v0, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public recycle(Ljava/util/List;)V
    .locals 3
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
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 83
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 84
    iget-object p1, p0, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;->mRemote:Landroid/os/IBinder;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-interface {p1, v2, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 86
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public sendCall(Lcom/taobao/aranger/core/entity/Call;)Lcom/taobao/aranger/core/entity/Reply;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 51
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    const/4 v1, 0x0

    .line 54
    :try_start_0
    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Call;->isOneWay()Z

    move-result v2

    if-nez v2, :cond_0

    .line 55
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    const/4 v3, 0x0

    .line 57
    :try_start_1
    invoke-virtual {p1, v0, v3}, Lcom/taobao/aranger/core/entity/Call;->writeToParcel(Landroid/os/Parcel;I)V

    .line 58
    iget-object v4, p0, Lcom/taobao/aranger/core/ipc/proxy/RemoteServiceProxy;->mRemote:Landroid/os/IBinder;

    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Call;->isOneWay()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    invoke-interface {v4, v3, v0, v2, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    if-eqz v2, :cond_2

    .line 60
    invoke-virtual {v2}, Landroid/os/Parcel;->dataSize()I

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lcom/taobao/aranger/core/entity/Reply;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, v2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/aranger/core/entity/Reply;

    goto :goto_2

    :cond_2
    invoke-static {}, Lcom/taobao/aranger/core/entity/Reply;->obtain()Lcom/taobao/aranger/core/entity/Reply;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/taobao/aranger/core/entity/Reply;->setResult(Ljava/lang/Object;)Lcom/taobao/aranger/core/entity/Reply;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 62
    :goto_2
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    if-eqz v2, :cond_3

    .line 64
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    :cond_3
    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_3

    :catchall_1
    move-exception p1

    move-object v2, v1

    .line 62
    :goto_3
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    if-eqz v2, :cond_4

    .line 64
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    :cond_4
    throw p1
.end method
