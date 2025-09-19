.class public Lorg/apache/tools/ant/types/spi/Service;
.super Lorg/apache/tools/ant/ProjectComponent;
.source "Service.java"


# instance fields
.field private providerList:Ljava/util/List;

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/spi/Service;->providerList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addConfiguredProvider(Lorg/apache/tools/ant/types/spi/Provider;)V
    .locals 1

    .line 58
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/spi/Provider;->check()V

    .line 59
    iget-object v0, p0, Lorg/apache/tools/ant/types/spi/Service;->providerList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public check()V
    .locals 3

    .line 109
    iget-object v0, p0, Lorg/apache/tools/ant/types/spi/Service;->type:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 114
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    .line 118
    iget-object v0, p0, Lorg/apache/tools/ant/types/spi/Service;->providerList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 119
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/spi/Service;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "provider attribute or nested provider element must be set!"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 115
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/spi/Service;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "Invalid empty type classname"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 110
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/spi/Service;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "type attribute must be set for service element"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public getAsStream()Ljava/io/InputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 93
    new-instance v1, Ljava/io/OutputStreamWriter;

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 94
    iget-object v2, p0, Lorg/apache/tools/ant/types/spi/Service;->providerList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 95
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 96
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/ant/types/spi/Provider;

    .line 97
    invoke-virtual {v3}, Lorg/apache/tools/ant/types/spi/Provider;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v3, "\n"

    .line 98
    invoke-virtual {v1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 100
    :cond_0
    invoke-virtual {v1}, Ljava/io/Writer;->close()V

    .line 101
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object v1
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lorg/apache/tools/ant/types/spi/Service;->type:Ljava/lang/String;

    return-object v0
.end method

.method public setProvider(Ljava/lang/String;)V
    .locals 1

    .line 48
    new-instance v0, Lorg/apache/tools/ant/types/spi/Provider;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/spi/Provider;-><init>()V

    .line 49
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/spi/Provider;->setClassName(Ljava/lang/String;)V

    .line 50
    iget-object p1, p0, Lorg/apache/tools/ant/types/spi/Service;->providerList:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lorg/apache/tools/ant/types/spi/Service;->type:Ljava/lang/String;

    return-void
.end method
