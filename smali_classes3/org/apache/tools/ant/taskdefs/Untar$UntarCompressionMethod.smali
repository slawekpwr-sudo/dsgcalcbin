.class public final Lorg/apache/tools/ant/taskdefs/Untar$UntarCompressionMethod;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "Untar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Untar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UntarCompressionMethod"
.end annotation


# static fields
.field private static final BZIP2:Ljava/lang/String; = "bzip2"

.field private static final GZIP:Ljava/lang/String; = "gzip"

.field private static final NONE:Ljava/lang/String; = "none"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 178
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    const-string v0, "none"

    .line 179
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Untar$UntarCompressionMethod;->setValue(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public decompress(Ljava/lang/String;Ljava/io/InputStream;)Ljava/io/InputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 205
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Untar$UntarCompressionMethod;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "gzip"

    .line 206
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 207
    new-instance p1, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p1, p2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    return-object p1

    :cond_0
    const-string v1, "bzip2"

    .line 209
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    new-array v0, v0, [C

    .line 210
    fill-array-data v0, :array_0

    const/4 v1, 0x0

    .line 211
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_2

    .line 212
    invoke-virtual {p2}, Ljava/io/InputStream;->read()I

    move-result v2

    aget-char v3, v0, v1

    if-ne v2, v3, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 213
    :cond_1
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Invalid bz2 file."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 217
    :cond_2
    new-instance p1, Lorg/apache/tools/bzip2/CBZip2InputStream;

    invoke-direct {p1, p2}, Lorg/apache/tools/bzip2/CBZip2InputStream;-><init>(Ljava/io/InputStream;)V

    return-object p1

    :cond_3
    return-object p2

    nop

    :array_0
    .array-data 2
        0x42s
        0x5as
    .end array-data
.end method

.method public getValues()[Ljava/lang/String;
    .locals 3

    const-string v0, "none"

    const-string v1, "gzip"

    const-string v2, "bzip2"

    .line 188
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
