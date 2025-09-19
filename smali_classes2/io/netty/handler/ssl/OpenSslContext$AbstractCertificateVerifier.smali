.class abstract Lio/netty/handler/ssl/OpenSslContext$AbstractCertificateVerifier;
.super Ljava/lang/Object;
.source "OpenSslContext.java"

# interfaces
.implements Lorg/apache/tomcat/jni/CertificateVerifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/ssl/OpenSslContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x400
    name = "AbstractCertificateVerifier"
.end annotation


# instance fields
.field final synthetic this$0:Lio/netty/handler/ssl/OpenSslContext;


# direct methods
.method constructor <init>(Lio/netty/handler/ssl/OpenSslContext;)V
    .locals 0

    .line 447
    iput-object p1, p0, Lio/netty/handler/ssl/OpenSslContext$AbstractCertificateVerifier;->this$0:Lio/netty/handler/ssl/OpenSslContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract verify(Lio/netty/handler/ssl/OpenSslEngine;[Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public final verify(J[[BLjava/lang/String;)Z
    .locals 1

    .line 450
    invoke-static {p3}, Lio/netty/handler/ssl/OpenSslContext;->certificates([[B)[Ljava/security/cert/X509Certificate;

    move-result-object p3

    .line 451
    iget-object v0, p0, Lio/netty/handler/ssl/OpenSslContext$AbstractCertificateVerifier;->this$0:Lio/netty/handler/ssl/OpenSslContext;

    invoke-static {v0}, Lio/netty/handler/ssl/OpenSslContext;->access$100(Lio/netty/handler/ssl/OpenSslContext;)Lio/netty/handler/ssl/OpenSslEngineMap;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lio/netty/handler/ssl/OpenSslEngineMap;->remove(J)Lio/netty/handler/ssl/OpenSslEngine;

    move-result-object p1

    .line 453
    :try_start_0
    invoke-virtual {p0, p1, p3, p4}, Lio/netty/handler/ssl/OpenSslContext$AbstractCertificateVerifier;->verify(Lio/netty/handler/ssl/OpenSslEngine;[Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p2

    .line 456
    invoke-static {}, Lio/netty/handler/ssl/OpenSslContext;->access$200()Lio/netty/util/internal/logging/InternalLogger;

    move-result-object p3

    const-string p4, "verification of certificate failed"

    invoke-interface {p3, p4, p2}, Lio/netty/util/internal/logging/InternalLogger;->debug(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 457
    new-instance p3, Ljavax/net/ssl/SSLHandshakeException;

    const-string p4, "General OpenSslEngine problem"

    invoke-direct {p3, p4}, Ljavax/net/ssl/SSLHandshakeException;-><init>(Ljava/lang/String;)V

    .line 458
    invoke-virtual {p3, p2}, Ljavax/net/ssl/SSLHandshakeException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 459
    iput-object p3, p1, Lio/netty/handler/ssl/OpenSslEngine;->handshakeException:Ljavax/net/ssl/SSLHandshakeException;

    const/4 p1, 0x0

    return p1
.end method
