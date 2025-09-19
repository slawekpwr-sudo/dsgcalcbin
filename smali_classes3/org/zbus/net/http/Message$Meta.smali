.class Lorg/zbus/net/http/Message$Meta;
.super Ljava/lang/Object;
.source "Message.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/net/http/Message;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Meta"
.end annotation


# static fields
.field static final BLANK:[B

.field static final PREFIX:[B

.field static final SUFFIX:[B

.field static httpMethod:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static httpStatus:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field method:Ljava/lang/String;

.field requestParams:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field requestPath:Ljava/lang/String;

.field status:Ljava/lang/String;

.field url:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 715
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lorg/zbus/net/http/Message$Meta;->httpMethod:Ljava/util/Set;

    .line 716
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    .line 719
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpMethod:Ljava/util/Set;

    const-string v1, "GET"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 720
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpMethod:Ljava/util/Set;

    const-string v1, "POST"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 721
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpMethod:Ljava/util/Set;

    const-string v1, "PUT"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 722
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpMethod:Ljava/util/Set;

    const-string v1, "DELETE"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 723
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpMethod:Ljava/util/Set;

    const-string v1, "HEAD"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 724
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpMethod:Ljava/util/Set;

    const-string v1, "OPTIONS"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 726
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "101"

    const-string v2, "Switching Protocols"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 727
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "200"

    const-string v2, "OK"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 728
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "201"

    const-string v2, "Created"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 729
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "202"

    const-string v2, "Accepted"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 730
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "204"

    const-string v2, "No Content"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 731
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "206"

    const-string v2, "Partial Content"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 732
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "301"

    const-string v2, "Moved Permanently"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 733
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "304"

    const-string v2, "Not Modified"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 734
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "400"

    const-string v2, "Bad Request"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 735
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "401"

    const-string v2, "Unauthorized"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 736
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "403"

    const-string v2, "Forbidden"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 737
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "404"

    const-string v2, "Not Found"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 738
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "405"

    const-string v2, "Method Not Allowed"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 739
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "416"

    const-string v2, "Requested Range Not Satisfiable"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 740
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    const-string v1, "500"

    const-string v2, "Internal Server Error"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, " "

    .line 776
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    sput-object v0, Lorg/zbus/net/http/Message$Meta;->BLANK:[B

    const-string v0, "HTTP/1.1 "

    .line 777
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    sput-object v0, Lorg/zbus/net/http/Message$Meta;->PREFIX:[B

    const-string v0, " HTTP/1.1"

    .line 778
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    sput-object v0, Lorg/zbus/net/http/Message$Meta;->SUFFIX:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 780
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "GET"

    .line 708
    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->method:Ljava/lang/String;

    const-string v0, "/"

    .line 710
    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    .line 712
    iget-object v0, p0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 792
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "GET"

    .line 708
    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->method:Ljava/lang/String;

    const-string v0, "/"

    .line 710
    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    .line 712
    iget-object v0, p0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    const-string v0, ""

    .line 793
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 796
    :cond_0
    new-instance v0, Ljava/util/StringTokenizer;

    invoke-direct {v0, p1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 797
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    .line 798
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "HTTP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 799
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/net/http/Message$Meta;->status:Ljava/lang/String;

    return-void

    .line 803
    :cond_1
    iput-object p1, p0, Lorg/zbus/net/http/Message$Meta;->method:Ljava/lang/String;

    .line 804
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    .line 805
    iget-object p1, p0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/zbus/net/http/Message$Meta;->decodeUrl(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/net/http/Message$Meta;)V
    .locals 1

    .line 782
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "GET"

    .line 708
    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->method:Ljava/lang/String;

    const-string v0, "/"

    .line 710
    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    .line 712
    iget-object v0, p0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    .line 783
    iget-object v0, p1, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    .line 784
    iget-object v0, p1, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    .line 785
    iget-object v0, p1, Lorg/zbus/net/http/Message$Meta;->method:Ljava/lang/String;

    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->method:Ljava/lang/String;

    .line 786
    iget-object v0, p1, Lorg/zbus/net/http/Message$Meta;->status:Ljava/lang/String;

    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->status:Ljava/lang/String;

    .line 787
    iget-object p1, p1, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    if-eqz p1, :cond_0

    .line 788
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    :cond_0
    return-void
.end method

.method private calcUrl()V
    .locals 5

    .line 822
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 823
    iget-object v1, p0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 824
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 826
    :cond_0
    iget-object v1, p0, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    if-eqz v1, :cond_2

    const-string v1, "?"

    .line 827
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 828
    iget-object v1, p0, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 829
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 830
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 831
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 832
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "&&"

    .line 833
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 837
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    return-void
.end method

.method private decodeUrl(Ljava/lang/String;)V
    .locals 5

    const/16 v0, 0x3f

    .line 840
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    .line 842
    invoke-static {p1}, Lorg/zbus/net/http/Message;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    goto :goto_0

    .line 844
    :cond_0
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    .line 846
    :goto_0
    iget-object v2, p0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 847
    iget-object v2, p0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 848
    iget-object v2, p0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    :cond_1
    if-gez v0, :cond_2

    return-void

    .line 852
    :cond_2
    iget-object v2, p0, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    if-nez v2, :cond_3

    .line 853
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    :cond_3
    add-int/lit8 v0, v0, 0x1

    .line 855
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 856
    new-instance v0, Ljava/util/StringTokenizer;

    const-string v2, "&"

    invoke-direct {v0, p1, v2}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 857
    :goto_1
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 858
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    const/16 v2, 0x3d

    .line 859
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_4

    .line 861
    iget-object v3, p0, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/zbus/net/http/Message;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    .line 862
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/zbus/net/http/Message;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 861
    invoke-interface {v3, v4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 864
    :cond_4
    iget-object v2, p0, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    invoke-static {p1}, Lorg/zbus/net/http/Message;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v3, ""

    invoke-interface {v2, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_5
    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 809
    iget-object v0, p0, Lorg/zbus/net/http/Message$Meta;->method:Ljava/lang/String;

    return-object v0
.end method

.method public getRequestParam(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 870
    iget-object v0, p0, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 871
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getRequestParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 875
    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message$Meta;->getRequestParam(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    move-object p1, p2

    :cond_0
    return-object p1
.end method

.method public setMethod(Ljava/lang/String;)V
    .locals 0

    .line 813
    iput-object p1, p0, Lorg/zbus/net/http/Message$Meta;->method:Ljava/lang/String;

    return-void
.end method

.method public setRequestParam(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 888
    iget-object v0, p0, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 889
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    .line 891
    :cond_0
    iget-object v0, p0, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 892
    invoke-direct {p0}, Lorg/zbus/net/http/Message$Meta;->calcUrl()V

    return-void
.end method

.method public setRequestPath(Ljava/lang/String;)V
    .locals 0

    .line 883
    iput-object p1, p0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    .line 884
    invoke-direct {p0}, Lorg/zbus/net/http/Message$Meta;->calcUrl()V

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 817
    iput-object p1, p0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    .line 818
    invoke-direct {p0, p1}, Lorg/zbus/net/http/Message$Meta;->decodeUrl(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 745
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 747
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message$Meta;->writeTo(Ljava/io/OutputStream;)V

    .line 748
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public writeTo(Ljava/io/OutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 756
    iget-object v0, p0, Lorg/zbus/net/http/Message$Meta;->status:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 757
    sget-object v1, Lorg/zbus/net/http/Message$Meta;->httpStatus:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "Unknown Status"

    .line 761
    :cond_0
    sget-object v1, Lorg/zbus/net/http/Message$Meta;->PREFIX:[B

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    .line 762
    iget-object v1, p0, Lorg/zbus/net/http/Message$Meta;->status:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    .line 763
    sget-object v1, Lorg/zbus/net/http/Message$Meta;->BLANK:[B

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    .line 764
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    goto :goto_0

    .line 766
    :cond_1
    iget-object v0, p0, Lorg/zbus/net/http/Message$Meta;->method:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_2

    move-object v0, v1

    .line 768
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 769
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->BLANK:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 770
    iget-object v0, p0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    if-nez v0, :cond_3

    move-object v0, v1

    .line 772
    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 773
    sget-object v0, Lorg/zbus/net/http/Message$Meta;->SUFFIX:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    :goto_0
    return-void
.end method
