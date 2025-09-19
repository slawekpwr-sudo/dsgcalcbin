.class public Lorg/apache/tools/ant/taskdefs/Concat$TextElement;
.super Lorg/apache/tools/ant/ProjectComponent;
.source "Concat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Concat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TextElement"
.end annotation


# instance fields
.field private encoding:Ljava/lang/String;

.field private filtering:Z

.field private trim:Z

.field private trimLeading:Z

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 90
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const-string v0, ""

    .line 91
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    const/4 v0, 0x0

    .line 92
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->trimLeading:Z

    .line 93
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->trim:Z

    const/4 v0, 0x1

    .line 94
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->filtering:Z

    const/4 v0, 0x0

    .line 95
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->encoding:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$900(Lorg/apache/tools/ant/taskdefs/Concat$TextElement;)Z
    .locals 0

    .line 90
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->getFiltering()Z

    move-result p0

    return p0
.end method

.method private getFiltering()Z
    .locals 1

    .line 110
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->filtering:Z

    return v0
.end method


# virtual methods
.method public addText(Ljava/lang/String;)V
    .locals 2

    .line 156
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    return-void
.end method

.method public getValue()Ljava/lang/String;
    .locals 8

    .line 179
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_0

    .line 180
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    .line 182
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    .line 183
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    .line 185
    :cond_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->trimLeading:Z

    if-eqz v0, :cond_7

    .line 186
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    .line 187
    new-instance v1, Ljava/lang/StringBuffer;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 190
    :goto_0
    array-length v6, v0

    if-ge v4, v6, :cond_6

    add-int/lit8 v6, v4, 0x1

    .line 191
    aget-char v4, v0, v4

    if-eqz v5, :cond_4

    const/16 v7, 0x20

    if-eq v4, v7, :cond_3

    const/16 v7, 0x9

    if-ne v4, v7, :cond_2

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    move v4, v6

    goto :goto_0

    .line 198
    :cond_4
    :goto_2
    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/16 v7, 0xa

    if-eq v4, v7, :cond_5

    const/16 v7, 0xd

    if-ne v4, v7, :cond_3

    :cond_5
    const/4 v5, 0x1

    goto :goto_1

    .line 203
    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    .line 205
    :cond_7
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->trim:Z

    if-eqz v0, :cond_8

    .line 206
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    .line 208
    :cond_8
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;

    return-object v0
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 130
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 136
    :try_start_0
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->encoding:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 137
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    :goto_0
    move-object v0, v1

    goto :goto_1

    .line 139
    :cond_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->encoding:Ljava/lang/String;

    invoke-direct {v2, v3, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    goto :goto_0

    .line 143
    :goto_1
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->safeReadFully(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->value:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 149
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Reader;)V

    return-void

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 145
    :try_start_1
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 149
    :goto_2
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/Reader;)V

    .line 147
    throw p1

    .line 131
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "File "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p1, " does not exist."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setFiltering(Z)V
    .locals 0

    .line 105
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->filtering:Z

    return-void
.end method

.method public setTrim(Z)V
    .locals 0

    .line 172
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->trim:Z

    return-void
.end method

.method public setTrimLeading(Z)V
    .locals 0

    .line 164
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Concat$TextElement;->trimLeading:Z

    return-void
.end method
