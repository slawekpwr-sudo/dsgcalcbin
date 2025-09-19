.class public final Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapterFactory;
.super Ljava/lang/Object;
.source "RmicAdapterFactory.java"


# static fields
.field public static final DEFAULT_COMPILER:Ljava/lang/String; = "default"

.field public static final ERROR_NOT_RMIC_ADAPTER:Ljava/lang/String; = "Class of unexpected Type: "

.field public static final ERROR_UNKNOWN_COMPILER:Ljava/lang/String; = "Class not found: "

.field static synthetic class$org$apache$tools$ant$taskdefs$rmic$RmicAdapter:Ljava/lang/Class;

.field static synthetic class$org$apache$tools$ant$taskdefs$rmic$RmicAdapterFactory:Ljava/lang/Class;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 104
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

.method public static getRmic(Ljava/lang/String;Lorg/apache/tools/ant/Task;)Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 70
    sget-object p1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "default"

    .line 73
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "kaffe"

    const-string v2, "sun"

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    .line 74
    :cond_0
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/rmic/KaffeRmic;->isAvailable()Z

    move-result p1

    if-eqz p1, :cond_1

    move-object p1, v1

    goto :goto_0

    :cond_1
    move-object p1, v2

    .line 78
    :cond_2
    :goto_0
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 79
    new-instance p0, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/rmic/SunRmic;-><init>()V

    return-object p0

    .line 80
    :cond_3
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 81
    new-instance p0, Lorg/apache/tools/ant/taskdefs/rmic/KaffeRmic;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/rmic/KaffeRmic;-><init>()V

    return-object p0

    :cond_4
    const-string v0, "weblogic"

    .line 82
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 83
    new-instance p0, Lorg/apache/tools/ant/taskdefs/rmic/WLRmic;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/rmic/WLRmic;-><init>()V

    return-object p0

    :cond_5
    const-string v0, "forking"

    .line 84
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 85
    new-instance p0, Lorg/apache/tools/ant/taskdefs/rmic/ForkingSunRmic;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/rmic/ForkingSunRmic;-><init>()V

    return-object p0

    :cond_6
    const-string v0, "xnew"

    .line 86
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 87
    new-instance p0, Lorg/apache/tools/ant/taskdefs/rmic/XNewRmic;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/rmic/XNewRmic;-><init>()V

    return-object p0

    .line 90
    :cond_7
    invoke-static {p0}, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapterFactory;->resolveClassName(Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;

    move-result-object p0

    return-object p0
.end method

.method private static resolveClassName(Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 103
    sget-object v0, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapterFactory;->class$org$apache$tools$ant$taskdefs$rmic$RmicAdapterFactory:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "org.apache.tools.ant.taskdefs.rmic.RmicAdapterFactory"

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapterFactory;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapterFactory;->class$org$apache$tools$ant$taskdefs$rmic$RmicAdapterFactory:Ljava/lang/Class;

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    sget-object v1, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapterFactory;->class$org$apache$tools$ant$taskdefs$rmic$RmicAdapter:Ljava/lang/Class;

    if-nez v1, :cond_1

    const-string v1, "org.apache.tools.ant.taskdefs.rmic.RmicAdapter"

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapterFactory;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapterFactory;->class$org$apache$tools$ant$taskdefs$rmic$RmicAdapter:Ljava/lang/Class;

    :cond_1
    invoke-static {p0, v0, v1}, Lorg/apache/tools/ant/util/ClasspathUtils;->newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/apache/tools/ant/taskdefs/rmic/RmicAdapter;

    return-object p0
.end method
