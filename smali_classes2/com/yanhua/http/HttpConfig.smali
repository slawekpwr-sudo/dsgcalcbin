.class public Lcom/yanhua/http/HttpConfig;
.super Ljava/lang/Object;
.source "HttpConfig.java"


# instance fields
.field private headerParams:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private isEncodeEnable:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Lcom/yanhua/http/HttpConfig;->isEncodeEnable:Z

    .line 19
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/yanhua/http/HttpConfig;->headerParams:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public addHeaderParam(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 32
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/http/HttpConfig;->headerParams:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 34
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public getHeaderParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/yanhua/http/HttpConfig;->headerParams:Ljava/util/Map;

    return-object v0
.end method

.method public isEncodeEnable()Z
    .locals 1

    .line 23
    iget-boolean v0, p0, Lcom/yanhua/http/HttpConfig;->isEncodeEnable:Z

    return v0
.end method

.method public setEncodeEnable(Z)V
    .locals 0

    .line 27
    iput-boolean p1, p0, Lcom/yanhua/http/HttpConfig;->isEncodeEnable:Z

    return-void
.end method

.method public setHeaderParams(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 38
    iput-object p1, p0, Lcom/yanhua/http/HttpConfig;->headerParams:Ljava/util/Map;

    return-void
.end method
