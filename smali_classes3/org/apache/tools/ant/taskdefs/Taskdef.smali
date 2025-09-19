.class public Lorg/apache/tools/ant/taskdefs/Taskdef;
.super Lorg/apache/tools/ant/taskdefs/Typedef;
.source "Taskdef.java"


# static fields
.field static synthetic class$org$apache$tools$ant$Task:Ljava/lang/Class;

.field static synthetic class$org$apache$tools$ant$TaskAdapter:Ljava/lang/Class;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Typedef;-><init>()V

    .line 49
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Taskdef;->class$org$apache$tools$ant$TaskAdapter:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.apache.tools.ant.TaskAdapter"

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Taskdef;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Taskdef;->class$org$apache$tools$ant$TaskAdapter:Ljava/lang/Class;

    :cond_0
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Taskdef;->setAdapterClass(Ljava/lang/Class;)V

    .line 50
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Taskdef;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    if-nez v0, :cond_1

    const-string v0, "org.apache.tools.ant.Task"

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Taskdef;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Taskdef;->class$org$apache$tools$ant$Task:Ljava/lang/Class;

    :cond_1
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Taskdef;->setAdaptToClass(Ljava/lang/Class;)V

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 49
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method
