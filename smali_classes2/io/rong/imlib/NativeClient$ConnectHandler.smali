.class Lio/rong/imlib/NativeClient$ConnectHandler;
.super Landroid/os/Handler;
.source "NativeClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/NativeClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ConnectHandler"
.end annotation


# instance fields
.field private mCallback:Lio/rong/imlib/NativeClient$IResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/rong/imlib/NativeClient$IResultCallback<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mConnectionEntries:[Lio/rong/imlib/NativeObject$ConnectionEntry;

.field private mConnectionPolicyEnable:Z

.field private mIsReconnect:Z

.field private mToken:Ljava/lang/String;

.field private mUserId:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 100
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lio/rong/imlib/NativeClient$ConnectHandler;)Lio/rong/imlib/NativeClient$IResultCallback;
    .locals 0

    .line 90
    iget-object p0, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mCallback:Lio/rong/imlib/NativeClient$IResultCallback;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imlib/NativeClient$ConnectHandler;)[Lio/rong/imlib/NativeObject$ConnectionEntry;
    .locals 0

    .line 90
    iget-object p0, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mConnectionEntries:[Lio/rong/imlib/NativeObject$ConnectionEntry;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imlib/NativeClient$ConnectHandler;)Z
    .locals 0

    .line 90
    iget-boolean p0, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mConnectionPolicyEnable:Z

    return p0
.end method


# virtual methods
.method public connect(Ljava/lang/String;Ljava/lang/String;Z[Lio/rong/imlib/NativeObject$ConnectionEntry;ZLio/rong/imlib/NativeClient$IResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z[",
            "Lio/rong/imlib/NativeObject$ConnectionEntry;",
            "Z",
            "Lio/rong/imlib/NativeClient$IResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 104
    iput-boolean p3, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mConnectionPolicyEnable:Z

    .line 105
    iput-object p4, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mConnectionEntries:[Lio/rong/imlib/NativeObject$ConnectionEntry;

    .line 106
    iput-object p6, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mCallback:Lio/rong/imlib/NativeClient$IResultCallback;

    .line 107
    iput-boolean p5, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mIsReconnect:Z

    .line 108
    iput-object p1, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mToken:Ljava/lang/String;

    .line 109
    iput-object p2, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mUserId:Ljava/lang/String;

    const/4 p1, 0x0

    .line 110
    invoke-virtual {p0, p1}, Lio/rong/imlib/NativeClient$ConnectHandler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 11

    .line 116
    iget-boolean v0, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mConnectionPolicyEnable:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 117
    iget-object v0, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mConnectionEntries:[Lio/rong/imlib/NativeObject$ConnectionEntry;

    goto :goto_0

    :cond_0
    new-array v0, v1, [Lio/rong/imlib/NativeObject$ConnectionEntry;

    const/4 v2, 0x0

    .line 120
    iget-object v3, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mConnectionEntries:[Lio/rong/imlib/NativeObject$ConnectionEntry;

    iget v4, p1, Landroid/os/Message;->what:I

    aget-object v3, v3, v4

    aput-object v3, v0, v2

    :goto_0
    move-object v8, v0

    .line 122
    iget p1, p1, Landroid/os/Message;->what:I

    add-int/2addr p1, v1

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[connect] tryConnect: times = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isRetry = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mIsReconnect:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", userPolicy = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mConnectionPolicyEnable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    invoke-static {}, Lio/rong/imlib/NativeClient;->access$300()Lio/rong/imlib/NativeClient;

    move-result-object v4

    iget-object v5, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mToken:Ljava/lang/String;

    iget-object v6, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mUserId:Ljava/lang/String;

    iget-boolean v7, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mConnectionPolicyEnable:Z

    iget-boolean v9, p0, Lio/rong/imlib/NativeClient$ConnectHandler;->mIsReconnect:Z

    new-instance v10, Lio/rong/imlib/NativeClient$ConnectHandler$1;

    invoke-direct {v10, p0, p1}, Lio/rong/imlib/NativeClient$ConnectHandler$1;-><init>(Lio/rong/imlib/NativeClient$ConnectHandler;I)V

    invoke-virtual/range {v4 .. v10}, Lio/rong/imlib/NativeClient;->tryConnect(Ljava/lang/String;Ljava/lang/String;Z[Lio/rong/imlib/NativeObject$ConnectionEntry;ZLio/rong/imlib/NativeClient$ConnectResultCallback;)V

    return-void
.end method
