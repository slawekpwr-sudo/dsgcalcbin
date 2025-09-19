.class public Lorg/zbus/rpc/RpcCodec$Response;
.super Ljava/lang/Object;
.source "RpcCodec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/rpc/RpcCodec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Response"
.end annotation


# static fields
.field public static final KEY_ERROR:Ljava/lang/String; = "error"

.field public static final KEY_RESULT:Ljava/lang/String; = "result"

.field public static final KEY_STACK_TRACE:Ljava/lang/String; = "stackTrace"


# instance fields
.field private encoding:Ljava/lang/String;

.field private error:Ljava/lang/Throwable;

.field private result:Ljava/lang/Object;

.field private stackTrace:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "UTF-8"

    .line 130
    iput-object v0, p0, Lorg/zbus/rpc/RpcCodec$Response;->encoding:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getEncoding()Ljava/lang/String;
    .locals 1

    .line 162
    iget-object v0, p0, Lorg/zbus/rpc/RpcCodec$Response;->encoding:Ljava/lang/String;

    return-object v0
.end method

.method public getError()Ljava/lang/Throwable;
    .locals 1

    .line 140
    iget-object v0, p0, Lorg/zbus/rpc/RpcCodec$Response;->error:Ljava/lang/Throwable;

    return-object v0
.end method

.method public getResult()Ljava/lang/Object;
    .locals 1

    .line 133
    iget-object v0, p0, Lorg/zbus/rpc/RpcCodec$Response;->result:Ljava/lang/Object;

    return-object v0
.end method

.method public getStackTrace()Ljava/lang/String;
    .locals 1

    .line 156
    iget-object v0, p0, Lorg/zbus/rpc/RpcCodec$Response;->stackTrace:Ljava/lang/String;

    return-object v0
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Response;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setError(Ljava/lang/Throwable;)V
    .locals 3

    .line 144
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Response;->error:Ljava/lang/Throwable;

    if-nez p1, :cond_0

    return-void

    .line 146
    :cond_0
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 147
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 148
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 149
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    .line 151
    :cond_1
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 152
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Response;->stackTrace:Ljava/lang/String;

    return-void
.end method

.method public setResult(Ljava/lang/Object;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Response;->result:Ljava/lang/Object;

    return-void
.end method

.method public setStackTrace(Ljava/lang/String;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Response;->stackTrace:Ljava/lang/String;

    return-void
.end method
