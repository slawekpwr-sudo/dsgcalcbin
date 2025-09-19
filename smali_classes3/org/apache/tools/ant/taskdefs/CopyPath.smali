.class public Lorg/apache/tools/ant/taskdefs/CopyPath;
.super Lorg/apache/tools/ant/Task;
.source "CopyPath.java"


# static fields
.field public static final ERROR_NO_DESTDIR:Ljava/lang/String; = "No destDir specified"

.field public static final ERROR_NO_MAPPER:Ljava/lang/String; = "No mapper specified"

.field public static final ERROR_NO_PATH:Ljava/lang/String; = "No path specified"

.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;


# instance fields
.field private destDir:Ljava/io/File;

.field private granularity:J

.field private mapper:Lorg/apache/tools/ant/util/FileNameMapper;

.field private path:Lorg/apache/tools/ant/types/Path;

.field private preserveLastModified:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/CopyPath;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 40
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 63
    sget-object v0, Lorg/apache/tools/ant/taskdefs/CopyPath;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v0}, Lorg/apache/tools/ant/util/FileUtils;->getFileTimestampGranularity()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->granularity:J

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->preserveLastModified:Z

    return-void
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/util/FileNameMapper;)V
    .locals 1

    .line 81
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    if-nez v0, :cond_0

    .line 84
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    return-void

    .line 82
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Only one mapper allowed"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createPath()Lorg/apache/tools/ant/types/Path;
    .locals 2

    .line 113
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->path:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 114
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/CopyPath;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->path:Lorg/apache/tools/ant/types/Path;

    .line 116
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->path:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method public execute()V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v2, " to "

    .line 165
    invoke-virtual/range {p0 .. p0}, Lorg/apache/tools/ant/taskdefs/CopyPath;->validateAttributes()V

    .line 166
    iget-object v0, v1, Lorg/apache/tools/ant/taskdefs/CopyPath;->path:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->list()[Ljava/lang/String;

    move-result-object v0

    .line 167
    array-length v3, v0

    const/4 v4, 0x3

    if-nez v3, :cond_0

    const-string v0, "Path is empty"

    .line 168
    invoke-virtual {v1, v0, v4}, Lorg/apache/tools/ant/taskdefs/CopyPath;->log(Ljava/lang/String;I)V

    return-void

    :cond_0
    const/4 v5, 0x0

    .line 172
    :goto_0
    array-length v6, v0

    if-ge v5, v6, :cond_5

    .line 174
    aget-object v6, v0, v5

    .line 175
    new-instance v15, Ljava/io/File;

    invoke-direct {v15, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 176
    iget-object v7, v1, Lorg/apache/tools/ant/taskdefs/CopyPath;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    invoke-interface {v7, v6}, Lorg/apache/tools/ant/util/FileNameMapper;->mapFileName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    move-object v14, v7

    check-cast v14, [Ljava/lang/String;

    const/4 v13, 0x0

    .line 178
    :goto_1
    array-length v7, v14

    if-ge v13, v7, :cond_4

    .line 179
    aget-object v7, v14, v13

    .line 180
    new-instance v12, Ljava/io/File;

    iget-object v8, v1, Lorg/apache/tools/ant/taskdefs/CopyPath;->destDir:Ljava/io/File;

    invoke-direct {v12, v8, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 182
    invoke-virtual {v15, v12}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 183
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    const-string v8, "Skipping self-copy of "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7, v4}, Lorg/apache/tools/ant/taskdefs/CopyPath;->log(Ljava/lang/String;I)V

    :goto_2
    move/from16 v21, v13

    move-object/from16 v20, v14

    move-object v4, v15

    goto :goto_3

    .line 186
    :cond_1
    invoke-virtual {v15}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 187
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    const-string v8, "Skipping directory "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lorg/apache/tools/ant/taskdefs/CopyPath;->log(Ljava/lang/String;)V

    goto :goto_2

    .line 191
    :cond_2
    :try_start_0
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    const-string v8, "Copying "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v7, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7, v4}, Lorg/apache/tools/ant/taskdefs/CopyPath;->log(Ljava/lang/String;I)V

    .line 193
    sget-object v7, Lorg/apache/tools/ant/taskdefs/CopyPath;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v16, 0x0

    iget-boolean v9, v1, Lorg/apache/tools/ant/taskdefs/CopyPath;->preserveLastModified:Z

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-virtual/range {p0 .. p0}, Lorg/apache/tools/ant/taskdefs/CopyPath;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v19
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v8, v15

    move/from16 v20, v9

    move-object v9, v12

    move-object v3, v12

    move/from16 v12, v16

    move/from16 v21, v13

    move/from16 v13, v20

    move-object/from16 v20, v14

    move-object/from16 v14, v17

    move-object v4, v15

    move-object/from16 v15, v18

    move-object/from16 v16, v19

    :try_start_1
    invoke-virtual/range {v7 .. v16}, Lorg/apache/tools/ant/util/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;Lorg/apache/tools/ant/types/FilterSetCollection;Ljava/util/Vector;ZZLjava/lang/String;Ljava/lang/String;Lorg/apache/tools/ant/Project;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_3
    add-int/lit8 v13, v21, 0x1

    move-object v15, v4

    move-object/from16 v14, v20

    const/4 v4, 0x3

    goto/16 :goto_1

    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    move-object v3, v12

    move-object v4, v15

    .line 196
    :goto_4
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v6, "Failed to copy "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v2, " due to "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 198
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v4

    if-nez v4, :cond_3

    .line 199
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " and I couldn\'t delete the corrupt "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    .line 201
    :cond_3
    new-instance v3, Lorg/apache/tools/ant/BuildException;

    invoke-virtual/range {p0 .. p0}, Lorg/apache/tools/ant/taskdefs/CopyPath;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v4

    invoke-direct {v3, v2, v0, v4}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v3

    :cond_4
    add-int/lit8 v5, v5, 0x1

    const/4 v4, 0x3

    goto/16 :goto_0

    :cond_5
    return-void
.end method

.method public setDestDir(Ljava/io/File;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->destDir:Ljava/io/File;

    return-void
.end method

.method public setGranularity(J)V
    .locals 0

    .line 127
    iput-wide p1, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->granularity:J

    return-void
.end method

.method public setPath(Lorg/apache/tools/ant/types/Path;)V
    .locals 1

    .line 94
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/CopyPath;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    return-void
.end method

.method public setPathRef(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 104
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/CopyPath;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void
.end method

.method public setPreserveLastModified(Z)V
    .locals 0

    .line 136
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->preserveLastModified:Z

    return-void
.end method

.method protected validateAttributes()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 147
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->destDir:Ljava/io/File;

    if-eqz v0, :cond_2

    .line 150
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    if-eqz v0, :cond_1

    .line 153
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/CopyPath;->path:Lorg/apache/tools/ant/types/Path;

    if-eqz v0, :cond_0

    return-void

    .line 154
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "No path specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 151
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "No mapper specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 148
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "No destDir specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
