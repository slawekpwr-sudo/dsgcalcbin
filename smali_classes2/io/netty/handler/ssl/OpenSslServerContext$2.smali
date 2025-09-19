.class Lio/netty/handler/ssl/OpenSslServerContext$2;
.super Lio/netty/handler/ssl/OpenSslContext$AbstractCertificateVerifier;
.source "OpenSslServerContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/netty/handler/ssl/OpenSslServerContext;-><init>(Ljava/io/File;Ljavax/net/ssl/TrustManagerFactory;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljavax/net/ssl/KeyManagerFactory;Ljava/lang/Iterable;Lio/netty/handler/ssl/CipherSuiteFilter;Lio/netty/handler/ssl/OpenSslApplicationProtocolNegotiator;JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/netty/handler/ssl/OpenSslServerContext;

.field final synthetic val$manager:Ljavax/net/ssl/X509TrustManager;


# direct methods
.method constructor <init>(Lio/netty/handler/ssl/OpenSslServerContext;Ljavax/net/ssl/X509TrustManager;)V
    .locals 0

    .line 392
    iput-object p1, p0, Lio/netty/handler/ssl/OpenSslServerContext$2;->this$0:Lio/netty/handler/ssl/OpenSslServerContext;

    iput-object p2, p0, Lio/netty/handler/ssl/OpenSslServerContext$2;->val$manager:Ljavax/net/ssl/X509TrustManager;

    invoke-direct {p0, p1}, Lio/netty/handler/ssl/OpenSslContext$AbstractCertificateVerifier;-><init>(Lio/netty/handler/ssl/OpenSslContext;)V

    return-void
.end method


# virtual methods
.method verify(Lio/netty/handler/ssl/OpenSslEngine;[Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 396
    iget-object p1, p0, Lio/netty/handler/ssl/OpenSslServerContext$2;->val$manager:Ljavax/net/ssl/X509TrustManager;

    invoke-interface {p1, p2, p3}, Ljavax/net/ssl/X509TrustManager;->checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V

    return-void
.end method
