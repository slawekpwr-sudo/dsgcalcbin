.class Lio/rong/imlib/NativeClient$38;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$GetSearchableWordListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->setOnReceiveMessageListener(Lio/rong/imlib/NativeClient$OnReceiveMessageListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;)V
    .locals 0

    .line 2720
    iput-object p1, p0, Lio/rong/imlib/NativeClient$38;->this$0:Lio/rong/imlib/NativeClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSearchableWord(Ljava/lang/String;[B)[B
    .locals 1

    .line 2724
    iget-object v0, p0, Lio/rong/imlib/NativeClient$38;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v0, p1, p2}, Lio/rong/imlib/NativeClient;->access$1200(Lio/rong/imlib/NativeClient;Ljava/lang/String;[B)Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    .line 2726
    instance-of p2, p1, Lio/rong/imlib/model/UnknownMessage;

    if-eqz p2, :cond_0

    const-string p1, ""

    goto :goto_0

    .line 2729
    :cond_0
    invoke-static {}, Lio/rong/imlib/NativeClient;->access$300()Lio/rong/imlib/NativeClient;

    move-result-object p2

    invoke-static {p2, p1}, Lio/rong/imlib/NativeClient;->access$1300(Lio/rong/imlib/NativeClient;Lio/rong/imlib/model/MessageContent;)Ljava/lang/String;

    move-result-object p1

    .line 2731
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    return-object p1
.end method
