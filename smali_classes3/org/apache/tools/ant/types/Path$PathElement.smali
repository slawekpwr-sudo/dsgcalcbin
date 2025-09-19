.class public Lorg/apache/tools/ant/types/Path$PathElement;
.super Ljava/lang/Object;
.source "Path.java"

# interfaces
.implements Lorg/apache/tools/ant/types/ResourceCollection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/Path;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PathElement"
.end annotation


# instance fields
.field private parts:[Ljava/lang/String;

.field private final synthetic this$0:Lorg/apache/tools/ant/types/Path;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/types/Path;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/Path$PathElement;->this$0:Lorg/apache/tools/ant/types/Path;

    return-void
.end method


# virtual methods
.method public getParts()[Ljava/lang/String;
    .locals 1

    .line 116
    iget-object v0, p0, Lorg/apache/tools/ant/types/Path$PathElement;->parts:[Ljava/lang/String;

    return-object v0
.end method

.method public isFilesystemOnly()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 3

    .line 124
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResourceIterator;

    iget-object v1, p0, Lorg/apache/tools/ant/types/Path$PathElement;->parts:[Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/types/resources/FileResourceIterator;-><init>(Ljava/io/File;[Ljava/lang/String;)V

    return-object v0
.end method

.method public setLocation(Ljava/io/File;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 98
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/tools/ant/types/Path;->translateFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iput-object v0, p0, Lorg/apache/tools/ant/types/Path$PathElement;->parts:[Ljava/lang/String;

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 1

    .line 107
    iget-object v0, p0, Lorg/apache/tools/ant/types/Path$PathElement;->this$0:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/apache/tools/ant/types/Path;->translatePath(Lorg/apache/tools/ant/Project;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/types/Path$PathElement;->parts:[Ljava/lang/String;

    return-void
.end method

.method public size()I
    .locals 1

    .line 140
    iget-object v0, p0, Lorg/apache/tools/ant/types/Path$PathElement;->parts:[Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    array-length v0, v0

    :goto_0
    return v0
.end method
