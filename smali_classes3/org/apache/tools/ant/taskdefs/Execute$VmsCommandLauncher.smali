.class Lorg/apache/tools/ant/taskdefs/Execute$VmsCommandLauncher;
.super Lorg/apache/tools/ant/taskdefs/Execute$Java13CommandLauncher;
.source "Execute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Execute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "VmsCommandLauncher"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    .line 1140
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Execute$Java13CommandLauncher;-><init>()V

    return-void
.end method

.method private createCommandFile([Ljava/lang/String;[Ljava/lang/String;)Ljava/io/File;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1193
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/Execute;->access$200()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    const-string v1, "ANT"

    const-string v2, ".COM"

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, Lorg/apache/tools/ant/util/FileUtils;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;ZZ)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 1196
    :try_start_0
    new-instance v2, Ljava/io/PrintWriter;

    new-instance v3, Ljava/io/FileWriter;

    invoke-direct {v3, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    const/4 v3, 0x0

    .line 1201
    :goto_0
    :try_start_1
    array-length v4, p2

    if-ge v3, v4, :cond_1

    .line 1202
    aget-object v4, p2, v3

    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    const-string v5, "$ DEFINE/NOLOG "

    .line 1204
    invoke-virtual {v2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1205
    aget-object v5, p2, v3

    invoke-virtual {v5, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v5, " \""

    .line 1206
    invoke-virtual {v2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1207
    aget-object v5, p2, v3

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v5, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const/16 v4, 0x22

    .line 1208
    invoke-virtual {v2, v4}, Ljava/io/PrintWriter;->println(C)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1212
    :cond_1
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-direct {p2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "$ "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    aget-object v1, p1, v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const/4 p2, 0x1

    .line 1213
    :goto_1
    array-length v1, p1

    if-ge p2, v1, :cond_2

    const-string v1, " -"

    .line 1214
    invoke-virtual {v2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1215
    aget-object v1, p1, p2

    invoke-virtual {v2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 1219
    :cond_2
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V

    return-object v0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catchall_1
    move-exception p1

    move-object v2, v1

    :goto_2
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V

    :cond_3
    throw p1
.end method

.method private deleteAfter(Ljava/io/File;Ljava/lang/Process;)V
    .locals 1

    .line 1226
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Execute$VmsCommandLauncher$1;

    invoke-direct {v0, p0, p2, p1}, Lorg/apache/tools/ant/taskdefs/Execute$VmsCommandLauncher$1;-><init>(Lorg/apache/tools/ant/taskdefs/Execute$VmsCommandLauncher;Ljava/lang/Process;Ljava/io/File;)V

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Execute$VmsCommandLauncher$1;->start()V

    return-void
.end method


# virtual methods
.method public exec(Lorg/apache/tools/ant/Project;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Process;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1154
    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/taskdefs/Execute$VmsCommandLauncher;->createCommandFile([Ljava/lang/String;[Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 1155
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-super {p0, p1, v0, p3}, Lorg/apache/tools/ant/taskdefs/Execute$Java13CommandLauncher;->exec(Lorg/apache/tools/ant/Project;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    .line 1157
    invoke-direct {p0, p2, p1}, Lorg/apache/tools/ant/taskdefs/Execute$VmsCommandLauncher;->deleteAfter(Ljava/io/File;Ljava/lang/Process;)V

    return-object p1
.end method

.method public exec(Lorg/apache/tools/ant/Project;[Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1176
    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/taskdefs/Execute$VmsCommandLauncher;->createCommandFile([Ljava/lang/String;[Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 1177
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-super {p0, p1, v0, p3, p4}, Lorg/apache/tools/ant/taskdefs/Execute$Java13CommandLauncher;->exec(Lorg/apache/tools/ant/Project;[Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;

    move-result-object p1

    .line 1179
    invoke-direct {p0, p2, p1}, Lorg/apache/tools/ant/taskdefs/Execute$VmsCommandLauncher;->deleteAfter(Ljava/io/File;Ljava/lang/Process;)V

    return-object p1
.end method
