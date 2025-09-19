.class public Lcom/yanhua/localserver/YHLocalServer;
.super Ljava/lang/Object;
.source "YHLocalServer.java"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "yhls-lib"

    .line 17
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native getRemoteFileUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native server(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native setDataFilePath(Ljava/lang/String;)V
.end method

.method public static native setLogFilePath(Ljava/lang/String;)V
.end method

.method public static native setRemoteDataFilePath(Ljava/lang/String;)V
.end method

.method public static native shutdownServer()V
.end method

.method public static native startServer(I)V
.end method
