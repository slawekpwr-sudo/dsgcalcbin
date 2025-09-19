.class Lcom/taobao/aranger/core/ipc/provider/ARangerProvider$RemoteService;
.super Landroid/os/Binder;
.source "ARangerProvider.java"

# interfaces
.implements Landroid/content/IContentProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/aranger/core/ipc/provider/ARangerProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RemoteService"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/taobao/aranger/core/ipc/provider/ARangerProvider;


# direct methods
.method constructor <init>(Lcom/taobao/aranger/core/ipc/provider/ARangerProvider;)V
    .locals 0

    .line 194
    iput-object p1, p0, Lcom/taobao/aranger/core/ipc/provider/ARangerProvider$RemoteService;->this$0:Lcom/taobao/aranger/core/ipc/provider/ARangerProvider;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string p1, "android.content.IContentProvider"

    .line 195
    invoke-virtual {p0, p0, p1}, Lcom/taobao/aranger/core/ipc/provider/ARangerProvider$RemoteService;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_4

    if-eq p1, v0, :cond_3

    const/16 p4, 0x15

    if-eq p1, p4, :cond_0

    return v0

    :cond_0
    const-string p1, "android.content.IContentProvider"

    .line 248
    invoke-virtual {p2, p1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 249
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p4, 0x11

    if-le p1, p4, :cond_1

    .line 250
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 252
    :cond_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p4, 0x1d

    if-lt p1, p4, :cond_2

    .line 253
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 255
    :cond_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 256
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 257
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readBundle(Ljava/lang/ClassLoader;)Landroid/os/Bundle;

    move-result-object p2

    .line 259
    iget-object v1, p0, Lcom/taobao/aranger/core/ipc/provider/ARangerProvider$RemoteService;->this$0:Lcom/taobao/aranger/core/ipc/provider/ARangerProvider;

    invoke-virtual {v1, p1, p4, p2}, Lcom/taobao/aranger/core/ipc/provider/ARangerProvider;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    .line 261
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 262
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    return v0

    .line 235
    :cond_3
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object p1

    .line 236
    new-instance p2, Lcom/taobao/aranger/core/ipc/provider/ARangerProvider$RemoteService$2;

    invoke-direct {p2, p0, p1}, Lcom/taobao/aranger/core/ipc/provider/ARangerProvider$RemoteService$2;-><init>(Lcom/taobao/aranger/core/ipc/provider/ARangerProvider$RemoteService;Ljava/util/List;)V

    invoke-static {p2}, Lcom/taobao/aranger/utils/IPCThreadCaller;->execute(Ljava/lang/Runnable;)V

    return v0

    .line 207
    :cond_4
    sget-object p1, Lcom/taobao/aranger/core/entity/Call;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/taobao/aranger/core/entity/Call;

    if-ne p4, v0, :cond_5

    .line 209
    new-instance p2, Lcom/taobao/aranger/core/ipc/provider/ARangerProvider$RemoteService$1;

    invoke-direct {p2, p0, p1}, Lcom/taobao/aranger/core/ipc/provider/ARangerProvider$RemoteService$1;-><init>(Lcom/taobao/aranger/core/ipc/provider/ARangerProvider$RemoteService;Lcom/taobao/aranger/core/entity/Call;)V

    invoke-static {p2}, Lcom/taobao/aranger/utils/IPCThreadCaller;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 221
    :cond_5
    :try_start_0
    iget-object p2, p0, Lcom/taobao/aranger/core/ipc/provider/ARangerProvider$RemoteService;->this$0:Lcom/taobao/aranger/core/ipc/provider/ARangerProvider;

    invoke-virtual {p2, p1}, Lcom/taobao/aranger/core/ipc/provider/ARangerProvider;->sendCall(Lcom/taobao/aranger/core/entity/Call;)Lcom/taobao/aranger/core/entity/Reply;

    move-result-object p2

    const-string/jumbo v1, "void"

    .line 222
    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Call;->getMethodWrapper()Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->getReturnType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 223
    invoke-virtual {p2}, Lcom/taobao/aranger/core/entity/Reply;->isError()Z

    move-result p1

    if-nez p1, :cond_6

    .line 224
    invoke-virtual {p2}, Lcom/taobao/aranger/core/entity/Reply;->getFlowParameterWrappers()[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object p1

    if-eqz p1, :cond_7

    :cond_6
    const/4 p1, 0x0

    .line 225
    invoke-virtual {p2, p3, p1}, Lcom/taobao/aranger/core/entity/Reply;->writeToParcel(Landroid/os/Parcel;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 228
    invoke-static {}, Lcom/taobao/aranger/core/entity/Reply;->obtain()Lcom/taobao/aranger/core/entity/Reply;

    move-result-object p2

    const/16 v1, 0xa

    .line 229
    invoke-virtual {p2, v1}, Lcom/taobao/aranger/core/entity/Reply;->setErrorCode(I)Lcom/taobao/aranger/core/entity/Reply;

    move-result-object p2

    .line 230
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/taobao/aranger/core/entity/Reply;->setErrorMessage(Ljava/lang/String;)Lcom/taobao/aranger/core/entity/Reply;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Lcom/taobao/aranger/core/entity/Reply;->writeToParcel(Landroid/os/Parcel;I)V

    :cond_7
    :goto_0
    return v0
.end method
