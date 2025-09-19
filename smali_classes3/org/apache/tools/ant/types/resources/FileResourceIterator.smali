.class public Lorg/apache/tools/ant/types/resources/FileResourceIterator;
.super Ljava/lang/Object;
.source "FileResourceIterator.java"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field private basedir:Ljava/io/File;

.field private files:[Ljava/lang/String;

.field private pos:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->pos:I

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->pos:I

    .line 45
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->basedir:Ljava/io/File;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;[Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/resources/FileResourceIterator;-><init>(Ljava/io/File;)V

    .line 56
    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->addFiles([Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addFiles([Ljava/lang/String;)V
    .locals 4

    .line 64
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->files:[Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    array-length v0, v0

    .line 65
    :goto_0
    array-length v2, p1

    add-int/2addr v2, v0

    new-array v2, v2, [Ljava/lang/String;

    if-lez v0, :cond_1

    .line 67
    iget-object v3, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->files:[Ljava/lang/String;

    invoke-static {v3, v1, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 69
    :cond_1
    iput-object v2, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->files:[Ljava/lang/String;

    .line 70
    iget-object v2, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->files:[Ljava/lang/String;

    array-length v3, p1

    invoke-static {p1, v1, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public hasNext()Z
    .locals 2

    .line 78
    iget v0, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->pos:I

    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->files:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 1

    .line 86
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->nextResource()Lorg/apache/tools/ant/types/resources/FileResource;

    move-result-object v0

    return-object v0
.end method

.method public nextResource()Lorg/apache/tools/ant/types/resources/FileResource;
    .locals 5

    .line 101
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->basedir:Ljava/io/File;

    iget-object v2, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->files:[Ljava/lang/String;

    iget v3, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->pos:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;->pos:I

    aget-object v2, v2, v3

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0

    .line 102
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .locals 1

    .line 93
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
